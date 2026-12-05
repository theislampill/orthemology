import GuardedTemporal
import CornerValueSupport
namespace Paper11.PartialGroundBridge
abbrev World := Nat → Paper11.Footprint.World
def observed (w : World) : Paper11.Temporal.World := fun t k => some (w t k)
structure Ground where
  expr : Paper11.Footprint.Expr
  epoch : Nat
  support : List Nat
  vals : Paper11.Footprint.World
  value : Nat
def Ground.True (w : World) (g : Ground) : Prop :=
  Paper11.CornerValueSupport.Matches g.support g.vals (w g.epoch) ∧ (Paper11.Footprint.evaluate g.expr (w g.epoch)).1 = g.value
-- First matching actual acquisition, never an owned flag or supplied answer.
def cellValue (epoch key : Nat) : List Paper11.Temporal.Claim → Option Nat
  | [] => none
  | .cell t k v :: cs => if t = epoch ∧ k = key then some v else cellValue epoch key cs
  | .equality _ :: cs => cellValue epoch key cs
theorem cellValue_record {cs : List Paper11.Temporal.Claim} {t k v : Nat}
    (h : cellValue t k cs = some v) : Paper11.Temporal.Claim.cell t k v ∈ cs := by
  induction cs with
  | nil => simp [cellValue] at h
  | cons c cs ih =>
    cases c with
    | equality e => exact List.mem_cons_of_mem _ (ih h)
    | cell t' k' v' =>
      by_cases he : t' = t ∧ k' = k
      · rcases he with ⟨rfl,rfl⟩
        simp [cellValue] at h
        subst v
        simp
      · simp [cellValue,he] at h
        exact List.mem_cons_of_mem _ (ih h)
def values (s : Paper11.Guarded.State) : Paper11.Footprint.World := fun k =>
  (cellValue s.core.epoch k s.core.acquired).getD 0
def covered (s : Paper11.Guarded.State) (S : List Nat) : Bool :=
  S.all (fun k => (cellValue s.core.epoch k s.core.acquired).isSome)
def SelectedSound (w : World) (s : Paper11.Guarded.State) (S : List Nat) : Prop :=
  ∀ k, k ∈ S → ∀ v, cellValue s.core.epoch k s.core.acquired = some v → w s.core.epoch k = v
theorem selected_of_core_sound {w : World} {s : Paper11.Guarded.State} (hs : s.core.Sound (observed w))
    (S : List Nat) : SelectedSound w s S := by
  intro k hk v hv
  have h := hs.1 _ (cellValue_record hv)
  exact Option.some.inj h
def derive (s : Paper11.Guarded.State) (e : Paper11.Footprint.Expr) (S : List Nat) : Option Ground :=
  if covered s S then
    (Paper11.CornerValueSupport.partialDecode e S (values s)).map (fun n => ⟨e,s.core.epoch,S,values s,n⟩)
  else none
theorem derive_sound {w : World} {s : Paper11.Guarded.State} {e : Paper11.Footprint.Expr} {S : List Nat} {g : Ground}
    (hs : SelectedSound w s S) (hd : derive s e S = some g) : g.True w := by
  unfold derive at hd
  split at hd
  · rename_i hc
    cases hn : Paper11.CornerValueSupport.partialDecode e S (values s) with
    | none => simp [hn] at hd
    | some n =>
      simp [hn] at hd
      subst g
      have hm : Paper11.CornerValueSupport.Matches S (values s) (w s.core.epoch) := by
        intro k hk
        have hi := List.all_eq_true.mp hc k hk
        cases hv : cellValue s.core.epoch k s.core.acquired with
        | none => simp [hv] at hi
        | some v => simpa [values,hv] using hs k hk v hv
      exact ⟨hm, Paper11.CornerValueSupport.partialDecode_sound e S (values s) n hn _ hm⟩
  · contradiction
-- Concrete new same-epoch acquisitions precede, and do not endorse, the old tail.
def fresh (w : World) (s : Paper11.Guarded.State) (S : List Nat) : Paper11.Guarded.State :=
  {s with core := {s.core with acquired := S.map (fun k => Paper11.Temporal.Claim.cell s.core.epoch k (w s.core.epoch k)) ++ s.core.acquired}}
def permittedFresh (w : World) (allow : Nat → Nat → Bool) (s : Paper11.Guarded.State) (S : List Nat) : Option Paper11.Guarded.State :=
  if S.all (allow s.core.epoch) then some (fresh w s S) else none
theorem run_append (w : Paper11.Temporal.World) (s : Paper11.Guarded.State) (a b : List Paper11.Guarded.Command) :
    Paper11.Guarded.run w s (a ++ b) = (Paper11.Guarded.run w s a).bind (fun t => Paper11.Guarded.run w t b) := by
  induction a generalizing s with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.cons_append, Paper11.Guarded.run]
    cases h : Paper11.Guarded.execute w s c <;> simp [h,ih]
-- This proves the batch is obtained by actual old interpreter execution.
theorem fresh_actual_run (w : World) (s : Paper11.Guarded.State) (S : List Nat) :
    Paper11.Guarded.run (observed w) s (S.reverse.map Paper11.Guarded.Command.read) = some (fresh w s S) := by
  induction S with
  | nil => simp [Paper11.Guarded.run,fresh]
  | cons k ks ih =>
    simp only [List.reverse_cons, List.map_append, run_append, ih]
    simp [Paper11.Guarded.run,Paper11.Guarded.execute,observed,fresh]
theorem cellValue_fresh (w : World) (s : Paper11.Guarded.State) (S : List Nat) (k : Nat) (hk : k ∈ S) :
    cellValue (fresh w s S).core.epoch k (fresh w s S).core.acquired = some (w s.core.epoch k) := by
  induction S with
  | nil => simp at hk
  | cons j js ih =>
    by_cases he : j = k
    · subst j; simp [fresh,cellValue]
    · have hm : k ∈ js := (List.mem_cons.mp hk).resolve_left (Ne.symm he)
      simpa [fresh,cellValue,he] using ih hm
theorem fresh_selected (w : World) (s : Paper11.Guarded.State) (S : List Nat) :
    SelectedSound w (fresh w s S) S := by
  intro k hk v hv
  have h := cellValue_fresh w s S k hk
  rw [h] at hv
  exact Option.some.inj hv
theorem fresh_derive_sound (w : World) (s : Paper11.Guarded.State) (S : List Nat) (e : Paper11.Footprint.Expr) (g : Ground)
    (hd : derive (fresh w s S) e S = some g) : g.True w :=
  derive_sound (fresh_selected w s S) hd
structure State where
  receiver : Paper11.Guarded.State := {}
  acquired : List Ground := []
  owned : List Ground := []
  reports : List Ground := []
def acquire (s : State) (e : Paper11.Footprint.Expr) (S : List Nat) : Option State :=
  (derive s.receiver e S).map (fun g => {s with acquired := g :: s.acquired})
def adopt (s : State) (i : Nat) : Option State :=
  (Paper11.Guarded.lookup s.acquired i).map (fun g => {s with owned := g :: s.owned})
-- Explicit epoch-bound reports; no stale-value transport is implemented.
def reportCurrent (s : State) (i : Nat) : Option State := do
  let g ← Paper11.Guarded.lookup s.acquired i
  if g.epoch = s.receiver.core.epoch then pure {s with reports := g :: s.reports} else none
def advance (w : World) (s : State) (next : Nat) : Option State :=
  (Paper11.Guarded.execute (observed w) s.receiver (.advance next)).map (fun r => {s with receiver := r})
theorem acquire_local {w : World} {s t : State} {e : Paper11.Footprint.Expr} {S : List Nat}
    (hs : SelectedSound w s.receiver S) (h : acquire s e S = some t) :
    ∃ g, g.True w ∧ t.acquired = g :: s.acquired ∧ t.owned = s.owned ∧ t.receiver = s.receiver := by
  cases hd : derive s.receiver e S with
  | none => simp [acquire,hd] at h
  | some g =>
    simp [acquire,hd] at h
    subst t
    exact ⟨g,derive_sound hs hd,rfl,rfl,rfl⟩
theorem adoption_is_copy {s t : State} {i : Nat} (h : adopt s i = some t) :
    ∃ g, g ∈ s.acquired ∧ t.owned = g :: s.owned ∧ t.acquired = s.acquired := by
  cases hl : Paper11.Guarded.lookup s.acquired i with
  | none => simp [adopt,hl] at h
  | some g =>
    simp [adopt,hl] at h
    subst t
    exact ⟨g,Paper11.Guarded.lookup_mem hl,rfl,rfl⟩
theorem current_report_local {w : World} {s t : State} {i : Nat}
    (hs : ∀ g, g ∈ s.acquired → g.True w) (h : reportCurrent s i = some t) :
    ∃ g, g ∈ s.acquired ∧ g.epoch = s.receiver.core.epoch ∧ g.True w ∧
      (Paper11.Footprint.evaluate g.expr (w s.receiver.core.epoch)).1 = g.value ∧ t.reports = g :: s.reports := by
  cases hl : Paper11.Guarded.lookup s.acquired i with
  | none => simp [reportCurrent,hl] at h
  | some g =>
    by_cases he : g.epoch = s.receiver.core.epoch
    · simp [reportCurrent,hl,he] at h
      subst t
      have hg := hs g (Paper11.Guarded.lookup_mem hl)
      exact ⟨g,Paper11.Guarded.lookup_mem hl,he,hg,by simpa [he] using hg.2,rfl⟩
    · simp [reportCurrent,hl,he] at h
theorem stale_rejected (s : State) (i : Nat) (g : Ground)
    (hl : Paper11.Guarded.lookup s.acquired i = some g) (he : g.epoch ≠ s.receiver.core.epoch) :
    reportCurrent s i = none := by simp [reportCurrent,hl,he]
theorem advance_preserves_history {w : World} {s t : State} {next : Nat}
    (h : advance w s next = some t) :
    t.acquired = s.acquired ∧ t.owned = s.owned ∧ t.reports = s.reports := by
  cases hr : Paper11.Guarded.execute (observed w) s.receiver (.advance next) with
  | none => simp [advance,hr] at h
  | some r => simp [advance,hr] at h; subst t; exact ⟨rfl,rfl,rfl⟩
-- Shape is obtained from the actual decoder output.
theorem derive_epoch {s : Paper11.Guarded.State} {e : Paper11.Footprint.Expr}
    {S : List Nat} {g : Ground} (h : derive s e S = some g) : g.epoch = s.core.epoch := by
  unfold derive at h
  split at h
  · cases hd : Paper11.CornerValueSupport.partialDecode e S (values s) with
    | none => simp [hd] at h
    | some n => simp [hd] at h; subst g; rfl
  · contradiction

def freshAcquire (w : World) (allow : Nat → Nat → Bool) (s : State)
    (e : Paper11.Footprint.Expr) (S : List Nat) : Option State := do
  let r ← permittedFresh w allow s.receiver S
  acquire {s with receiver := r} e S

theorem freshAcquire_local {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Paper11.Footprint.Expr} {S : List Nat}
    (h : freshAcquire w allow s e S = some t) :
    ∃ g, g.True w ∧ g.epoch = s.receiver.core.epoch ∧
      (∀ k, k ∈ S → allow s.receiver.core.epoch k = true) ∧
      Paper11.Guarded.run (observed w) s.receiver (S.reverse.map Paper11.Guarded.Command.read) = some t.receiver ∧
      t.receiver = fresh w s.receiver S ∧ t.acquired = g :: s.acquired ∧
      t.owned = s.owned ∧ t.reports = s.reports := by
  unfold freshAcquire permittedFresh at h
  split at h
  · rename_i hp
    cases hd : derive (fresh w s.receiver S) e S with
    | none => simp [acquire,hd] at h
    | some g =>
      simp [acquire,hd] at h
      subst t
      exact ⟨g, fresh_derive_sound w s.receiver S e g hd,
        by simpa [fresh] using (derive_epoch hd), List.all_eq_true.mp hp, fresh_actual_run w s.receiver S,
        rfl,rfl,rfl,rfl⟩
  · simp at h

-- Local adoption and current reporting of the new head need no old-state invariant.
theorem new_head_adopt_report (s : State) (g : Ground)
    (he : g.epoch = s.receiver.core.epoch) :
    let t := {s with acquired := g :: s.acquired}
    let u := {t with owned := g :: s.owned}
    let v := {u with reports := g :: s.reports}
    adopt t 0 = some u ∧ reportCurrent u 0 = some v := by
  simp [adopt,reportCurrent,Paper11.Guarded.lookup,he]

theorem fresh_derive_exists (w : World) (s : Paper11.Guarded.State)
    (S : List Nat) (e : Paper11.Footprint.Expr) (n : Nat)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w s.core.epoch) = some n) :
    derive (fresh w s S) e S = some ⟨e,s.core.epoch,S,values (fresh w s S),n⟩ := by
  have hc : covered (fresh w s S) S = true := by
    apply List.all_eq_true.mpr
    intro k hk
    simp [cellValue_fresh w s S k hk]
  have hv : Paper11.Footprint.AgreeOn S (values (fresh w s S)) (w s.core.epoch) := by
    intro k hk
    simp [values,cellValue_fresh w s S k hk]
  have hx := Paper11.CornerValueSupport.partialDecode_congr e S _ _ hv
  simp only [derive,hc,hx,hd]
  rfl

-- Existence, rather than only conditional safety: allowed determinate support can be
-- acquired, adopted and currently reported from arbitrary unrelated old histories.
theorem fresh_permitted_pipeline (w : World) (allow : Nat → Nat → Bool) (s : State)
    (e : Paper11.Footprint.Expr) (S : List Nat) (n : Nat)
    (hp : ∀ k, k ∈ S → allow s.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w s.receiver.core.epoch) = some n) :
    ∃ g t u v, freshAcquire w allow s e S = some t ∧ adopt t 0 = some u ∧
      reportCurrent u 0 = some v ∧ g.True w ∧ g.expr = e ∧ g.value = n ∧
      g.epoch = s.receiver.core.epoch ∧ t.acquired = g :: s.acquired ∧
      u.owned = g :: s.owned ∧ v.reports = g :: s.reports ∧
      t.receiver = fresh w s.receiver S := by
  let g : Ground := ⟨e,s.receiver.core.epoch,S,values (fresh w s.receiver S),n⟩
  let t : State := {s with receiver := fresh w s.receiver S, acquired := g :: s.acquired}
  let u : State := {t with owned := g :: s.owned}
  let v : State := {u with reports := g :: s.reports}
  have hg : derive (fresh w s.receiver S) e S = some g := fresh_derive_exists w s.receiver S e n hd
  refine ⟨g,t,u,v,?_,?_,?_,fresh_derive_sound w s.receiver S e g hg,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  · simp [freshAcquire,permittedFresh,List.all_eq_true.mpr hp,acquire,hg,t]
  · rfl
  · simp [reportCurrent,Paper11.Guarded.lookup,u,t,g,fresh,v]

def sevenWorld : World := fun _ _ => 7
def badOld : State := {receiver := {core := {acquired := [.cell 0 1 999], owned := [.cell 0 1 999]}}}
example : ¬ badOld.receiver.core.Sound (observed sevenWorld) := by
  intro h
  have hf := h.1 (.cell 0 1 999) (by simp [badOld])
  change some 7 = some 999 at hf
  contradiction
-- Two fresh reads suffice for this expression; the actual guard is not acquired.
example : (freshAcquire sevenWorld (fun _ _ => true) badOld
    Paper11.Footprint.branch [1,2]).map (fun t => (Paper11.Guarded.lookup t.acquired 0).map Ground.value) = some (some 7) := by
  rfl
example : (freshAcquire sevenWorld (fun _ _ => true) badOld
    Paper11.Footprint.branch [1,2]).map (fun t => t.receiver.core.acquired) =
      some [.cell 0 1 7,.cell 0 2 7,.cell 0 1 999] := by rfl
example : permittedFresh sevenWorld (fun _ k => k != 2) badOld.receiver [1,2] = none := by rfl
example : covered {core := {epoch := 1, acquired := [.cell 0 1 7]}} [1] = false := by rfl
example : covered {core := {acquired := [.cell 0 2 7]}} [1] = false := by rfl
example : derive {core := {acquired := [.cell 0 1 7]}} Paper11.Footprint.branch [1] = none := by rfl
-- Ownership cannot supply a missing acquired cell.
example : covered {core := {owned := [.cell 0 1 7]}} [1] = false := by rfl

#print axioms fresh_permitted_pipeline
#print axioms freshAcquire_local
#print axioms new_head_adopt_report
#print axioms derive_sound
#print axioms fresh_actual_run
#print axioms fresh_derive_sound
#print axioms acquire_local
#print axioms current_report_local
#print axioms stale_rejected
#print axioms advance_preserves_history
end Paper11.PartialGroundBridge
