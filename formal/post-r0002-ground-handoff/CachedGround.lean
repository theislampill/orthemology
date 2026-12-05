import PartialGroundBridge

/- Collaborator implementation of the principal cache design.
   Same-epoch retention is explicitly permitted by this interface contract.
   No permission authority, runtime I/O, human warrant or publication is certified. -/
namespace Paper11.CachedGround
open Paper11.PartialGroundBridge
abbrev Expr := Paper11.Footprint.Expr

structure Cache where
  receiver : Paper11.Guarded.State
  qualified : List Nat := []

def init (r : Paper11.Guarded.State) : Cache := ⟨r, []⟩
def Invariant (w : World) (c : Cache) : Prop :=
  ∀ k, k ∈ c.qualified →
    cellValue c.receiver.core.epoch k c.receiver.core.acquired =
      some (w c.receiver.core.epoch k)

theorem init_invariant (w : World) (r : Paper11.Guarded.State) :
    Invariant w (init r) := by simp [Invariant, init]

def missing (c : Cache) (S : List Nat) : List Nat :=
  S.filter (fun k => !(c.qualified.contains k))

theorem mem_missing (c : Cache) (S : List Nat) (k : Nat) :
    k ∈ missing c S ↔ k ∈ S ∧ k ∉ c.qualified := by simp [missing]

-- Actual first-match selector preservation, including arbitrary defective tails.
theorem cellValue_fresh_unchanged (w : World) (r : Paper11.Guarded.State)
    (M : List Nat) (k : Nat) (hk : k ∉ M) :
    cellValue (fresh w r M).core.epoch k (fresh w r M).core.acquired =
      cellValue r.core.epoch k r.core.acquired := by
  induction M with
  | nil => rfl
  | cons j js ih =>
    have hj : j ≠ k := by intro h; subst j; exact hk (by simp)
    have hs : k ∉ js := by intro h; exact hk (by simp [h])
    simpa [fresh, cellValue, hj] using ih hs

def filled (w : World) (c : Cache) (S : List Nat) : Cache :=
  ⟨fresh w c.receiver (missing c S), c.qualified ++ missing c S⟩

def fill (w : World) (allow : Nat → Nat → Bool) (c : Cache)
    (S : List Nat) : Option Cache :=
  if (missing c S).all (allow c.receiver.core.epoch) then some (filled w c S) else none

theorem filled_invariant {w : World} {c : Cache} (hc : Invariant w c)
    (S : List Nat) : Invariant w (filled w c S) := by
  intro k hk
  change k ∈ c.qualified ++ missing c S at hk
  change cellValue (fresh w c.receiver (missing c S)).core.epoch k
    (fresh w c.receiver (missing c S)).core.acquired = some (w c.receiver.core.epoch k)
  by_cases hm : k ∈ missing c S
  · exact cellValue_fresh w c.receiver (missing c S) k hm
  · rw [cellValue_fresh_unchanged w c.receiver (missing c S) k hm]
    exact hc k ((List.mem_append.mp hk).resolve_right hm)

theorem fill_invariant {w : World} {allow : Nat → Nat → Bool} {c d : Cache}
    {S : List Nat} (hc : Invariant w c) (h : fill w allow c S = some d) :
    Invariant w d := by
  unfold fill at h
  split at h
  · cases Option.some.inj h
    exact filled_invariant hc S
  · contradiction

theorem requested_qualified (c : Cache) (S : List Nat) (k : Nat) (hk : k ∈ S) :
    k ∈ (filled w c S).qualified := by
  by_cases ht : k ∈ c.qualified
  · exact List.mem_append_left _ ht
  · exact List.mem_append_right _ ((mem_missing c S k).mpr ⟨hk,ht⟩)

theorem filled_exact {w : World} {c : Cache} (hc : Invariant w c)
    (S : List Nat) (k : Nat) (hk : k ∈ S) :
    cellValue (filled w c S).receiver.core.epoch k
      (filled w c S).receiver.core.acquired =
      some (w (filled w c S).receiver.core.epoch k) :=
  filled_invariant hc S k (requested_qualified c S k hk)

theorem filled_covered {w : World} {c : Cache} (hc : Invariant w c)
    (S : List Nat) : covered (filled w c S).receiver S = true := by
  apply List.all_eq_true.mpr
  intro k hk
  simp [filled_exact hc S k hk]

theorem filled_selected {w : World} {c : Cache} (hc : Invariant w c)
    (S : List Nat) : SelectedSound w (filled w c S).receiver S := by
  intro k hk v hv
  rw [filled_exact hc S k hk] at hv
  exact Option.some.inj hv

-- none = denied; some (cache, none) = filled but underdetermined;
-- some (cache, some ground) = acquired. Decoder failure retains the filled cache.
def acquire (w : World) (allow : Nat → Nat → Bool) (c : Cache)
    (e : Expr) (S : List Nat) : Option (Cache × Option Ground) :=
  (fill w allow c S).map (fun d => (d, derive d.receiver e S))

theorem acquire_sound {w : World} {allow : Nat → Nat → Bool}
    {c d : Cache} {e : Expr} {S : List Nat} {g : Ground}
    (hc : Invariant w c) (h : acquire w allow c e S = some (d, some g)) :
    Invariant w d ∧ g.True w ∧ g.epoch = c.receiver.core.epoch := by
  simp only [acquire, fill] at h
  split at h
  · have hp := Option.some.inj h
    have he : filled w c S = d := congrArg Prod.fst hp
    have hd : derive (filled w c S).receiver e S = some g := congrArg Prod.snd hp
    subst d
    exact ⟨filled_invariant hc S, derive_sound (filled_selected hc S) hd,
      by simpa [filled, fresh] using derive_epoch hd⟩
  · simp at h

theorem fill_actual_run {w : World} {allow : Nat → Nat → Bool}
    {c d : Cache} {S : List Nat} (h : fill w allow c S = some d) :
    (∀ k, k ∈ missing c S → allow c.receiver.core.epoch k = true) ∧
    Paper11.Guarded.run (observed w) c.receiver
      ((missing c S).reverse.map Paper11.Guarded.Command.read) = some d.receiver := by
  unfold fill at h
  split at h
  · rename_i hp
    cases Option.some.inj h
    exact ⟨List.all_eq_true.mp hp, fresh_actual_run w c.receiver (missing c S)⟩
  · contradiction

theorem read_count (c : Cache) (S : List Nat) :
    ((missing c S).reverse.map Paper11.Guarded.Command.read).length =
      (missing c S).length := by simp

-- Distinct-count interpretation is restricted to duplicate-free requested supports.
theorem missing_nodup (c : Cache) {S : List Nat} (h : S.Nodup) :
    (missing c S).Nodup := h.filter _

def advance (w : World) (c : Cache) (next : Nat) : Option Cache :=
  (Paper11.Guarded.execute (observed w) c.receiver (.advance next)).map
    (fun r => ⟨r, []⟩)

theorem advance_frame {w : World} {c d : Cache} {next : Nat}
    (h : advance w c next = some d) :
    c.receiver.core.epoch < next ∧ d.receiver.core.epoch = next ∧
    d.qualified = [] ∧ d.receiver.core.acquired = c.receiver.core.acquired ∧
    d.receiver.core.owned = c.receiver.core.owned ∧
    d.receiver.reports = c.receiver.reports ∧ Invariant w d := by
  simp only [advance, Paper11.Guarded.execute] at h
  split at h
  · rename_i hn
    simp at h
    subst d
    exact ⟨hn,rfl,rfl,rfl,rfl,rfl,by simp [Invariant]⟩
  · simp at h

-- Authenticity is proved only for this callable transition closure.
-- Initialization may contain wholly defective raw claims, ownership and reports.
-- Each fill has its own permission predicate: later read permission can be withdrawn.
-- The predicate is a caller-supplied contract, not an authenticated authority.
inductive Reachable (w : World)
    (legacy : Paper11.Guarded.State) : Cache → Prop
  | initial : Reachable w legacy (init legacy)
  | fill {c d : Cache} {S : List Nat} {allow : Nat → Nat → Bool} :
      Reachable w legacy c → fill w allow c S = some d →
      Reachable w legacy d
  | advance {c d : Cache} {next : Nat} :
      Reachable w legacy c → advance w c next = some d →
      Reachable w legacy d

theorem reachable_invariant {w : World}
    {legacy : Paper11.Guarded.State} {c : Cache} (h : Reachable w legacy c) :
    Invariant w c := by
  induction h with
  | initial => exact init_invariant _ _
  | fill _ hf ih => exact fill_invariant ih hf
  | advance _ ha _ => exact (advance_frame ha).2.2.2.2.2.2


theorem fill_receiver (w : World) (allow : Nat → Nat → Bool) (c : Cache)
    (S : List Nat) :
    (fill w allow c S).map Cache.receiver =
      permittedFresh w allow c.receiver (missing c S) := by
  simp only [fill, permittedFresh]
  split <;> rfl

theorem acquire_retains_fill {w : World} {allow : Nat → Nat → Bool}
    {c d : Cache} {e : Expr} {S : List Nat} {out : Option Ground}
    (h : acquire w allow c e S = some (d,out)) :
    fill w allow c S = some d ∧ derive d.receiver e S = out := by
  cases hf : fill w allow c S with
  | none => simp [acquire,hf] at h
  | some f =>
    simp only [acquire,hf] at h
    have hp : (f, derive f.receiver e S) = (d,out) := Option.some.inj h
    have he : f = d := congrArg Prod.fst hp
    subst f
    exact ⟨rfl,congrArg Prod.snd hp⟩

theorem acquire_reachable {w : World} {allow : Nat → Nat → Bool}
    {legacy : Paper11.Guarded.State} {c d : Cache} {e : Expr}
    {S : List Nat} {out : Option Ground}
    (hc : Reachable w legacy c)
    (h : acquire w allow c e S = some (d,out)) : Reachable w legacy d :=
  .fill hc (acquire_retains_fill h).1

theorem filled_derive_exists {w : World} {c : Cache} (hc : Invariant w c)
    (S : List Nat) (e : Expr) (n : Nat)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w c.receiver.core.epoch) = some n) :
    derive (filled w c S).receiver e S =
      some ⟨e,c.receiver.core.epoch,S,values (filled w c S).receiver,n⟩ := by
  have hv : Paper11.Footprint.AgreeOn S (values (filled w c S).receiver)
      (w c.receiver.core.epoch) := by
    intro k hk
    simp only [values, filled_exact hc S k hk, Option.getD_some]
    rfl
  have hx := Paper11.CornerValueSupport.partialDecode_congr e S _ _ hv
  simp only [derive,filled_covered hc S,hx,hd]
  rfl

theorem permitted_acquire_exists {w : World} {c : Cache} (hc : Invariant w c)
    (allow : Nat → Nat → Bool) (S : List Nat) (e : Expr) (n : Nat)
    (hp : ∀ k, k ∈ missing c S → allow c.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w c.receiver.core.epoch) = some n) :
    acquire w allow c e S = some (filled w c S,
      some ⟨e,c.receiver.core.epoch,S,values (filled w c S).receiver,n⟩) := by
  simp only [acquire,fill,List.all_eq_true.mpr hp,ite_true]
  change some (filled w c S, derive (filled w c S).receiver e S) = _
  rw [filled_derive_exists hc S e n hd]

-- A fixed support's missing list is already duplicate-free when S is.
-- No statement chooses S or claims global optimality among determining supports.
theorem distinct_read_count (c : Cache) {S : List Nat} (h : S.Nodup) :
    (missing c S).Nodup ∧
    ((missing c S).reverse.map Paper11.Guarded.Command.read).length =
      (missing c S).length := ⟨missing_nodup c h,read_count c S⟩


theorem fill_history_frame {w : World} {allow : Nat → Nat → Bool}
    {c d : Cache} {S : List Nat} (h : fill w allow c S = some d) :
    (∀ x, x ∈ c.receiver.core.acquired → x ∈ d.receiver.core.acquired) ∧
    d.receiver.core.owned = c.receiver.core.owned ∧
    d.receiver.reports = c.receiver.reports := by
  unfold fill at h
  split at h
  · cases Option.some.inj h
    exact ⟨fun _ hx => List.mem_append_right _ hx,rfl,rfl⟩
  · contradiction

-- The legacy receiver is kept separately as the fixed reachability parameter.
-- Its raw claims remain in the receiver, but their truth is never assumed.
theorem reachable_legacy_frame {w : World}
    {legacy : Paper11.Guarded.State} {c : Cache} (h : Reachable w legacy c) :
    (∀ x, x ∈ legacy.core.acquired → x ∈ c.receiver.core.acquired) ∧
    c.receiver.core.owned = legacy.core.owned ∧ c.receiver.reports = legacy.reports := by
  induction h with
  | initial => exact ⟨fun _ hx => hx,rfl,rfl⟩
  | fill _ hf ih =>
    have hf := fill_history_frame hf
    exact ⟨fun x hx => hf.1 x (ih.1 x hx),hf.2.1.trans ih.2.1,hf.2.2.trans ih.2.2⟩
  | advance _ ha ih =>
    have ha := advance_frame ha
    exact ⟨fun x hx => by rw [ha.2.2.2.1]; exact ih.1 x hx,
      ha.2.2.2.2.1.trans ih.2.1,ha.2.2.2.2.2.1.trans ih.2.2⟩

#print axioms fill_history_frame
#print axioms reachable_legacy_frame
#print axioms cellValue_fresh_unchanged
#print axioms fill_invariant
#print axioms filled_exact
#print axioms filled_covered
#print axioms acquire_sound
#print axioms fill_actual_run
#print axioms read_count
#print axioms distinct_read_count
#print axioms advance_frame
#print axioms reachable_invariant
#print axioms fill_receiver
#print axioms acquire_retains_fill
#print axioms acquire_reachable
#print axioms filled_derive_exists
#print axioms permitted_acquire_exists
end Paper11.CachedGround

