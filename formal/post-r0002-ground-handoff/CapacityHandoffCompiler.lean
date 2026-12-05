import CertifiedGround

/- A distinct, budget-guarded transition system; frozen operations are unchanged.
   Resource identifiers and source read keys have separate descriptor roles.
   Costs are declared contracts, including an external reserved registry block. -/
namespace Paper11.CapacityHandoffCompiler
open Paper11.SelectedGroundHandoff
open Paper11.SelectedGroundHandoff.Output
open Paper11.SelectedGroundHandoff.Certification
abbrev State := Paper11.SelectedGroundHandoff.State
abbrev Joined := Paper11.JoinedCachedPublication.State
structure Descriptor where
  acquisition : List Nat
  maintenance : List Nat
  keys : List Nat
  maintenance_subset : ∀ k ∈ maintenance, k ∈ acquisition
inductive Command where
  | old (cmd : Paper11.SelectedGroundHandoff.Command)
  | enable (resource : Nat)
  | fresh (expectedLength : Nat)
def enableState (s : State) (k : Nat) : State :=
  if k ∈ s.enabled then s else {s with enabled := k :: s.enabled}
def rawExecute (w : World) (allow : Nat → Nat → Bool) (q : Target) (s : State) : Command → Option State
  | .old cmd => Paper11.SelectedGroundHandoff.execute w allow q s cmd
  | .enable k => some (enableState s k)
  | .fresh n => if s.joined.publication.core.acquired.length = n then some s else none
-- Checking every result avoids any unstated monotonicity assumption about cost.
def execute (w : World) (allow : Nat → Nat → Bool) (q : Target)
    (cost : List Nat → Nat) (budget : Nat) (s : State) (cmd : Command) : Option State := do
  let t ← rawExecute w allow q s cmd
  if cost t.enabled ≤ budget then some t else none

theorem execute_local {w allow q cost budget s t cmd}
    (h : execute w allow q cost budget s cmd = some t) :
    rawExecute w allow q s cmd = some t ∧ cost t.enabled ≤ budget := by
  unfold execute at h
  cases he : rawExecute w allow q s cmd with
  | none => simp [he] at h
  | some u =>
    simp [he] at h
    obtain ⟨hb,rfl⟩ := h
    exact ⟨rfl,hb⟩

theorem enable_invariant {w q s k} (hi : Invariant w q s) : Invariant w q (enableState s k) := by
  unfold enableState
  split
  · exact hi
  · exact ⟨hi.joined,hi.epoch,hi.provenance,hi.fresh,hi.unique⟩
theorem enable_coverage {q s k} (hc : Coverage q s) : Coverage q (enableState s k) := by
  unfold enableState
  split
  · exact hc
  · obtain ⟨r,hs,hr,⟨hn,he,hm⟩,ho,ha⟩ := hc
    exact ⟨r,hs,hr,⟨hn,fun j hj => List.mem_cons_of_mem _ (he j hj),hm⟩,ho,ha⟩
theorem raw_invariant {w allow q s t cmd} (hi : Invariant w q s)
    (h : rawExecute w allow q s cmd = some t) : Invariant w q t := by
  cases cmd with
  | old cmd => exact execute_invariant hi h
  | enable k => cases Option.some.inj h; exact enable_invariant hi
  | fresh n =>
    simp only [rawExecute] at h
    split at h
    · cases Option.some.inj h; exact hi
    · contradiction

theorem raw_coverage {w allow q s t cmd} (hi : Invariant w q s) (hc : Coverage q s)
    (h : rawExecute w allow q s cmd = some t) : Coverage q t := by
  cases cmd with
  | old cmd => exact successful_preserves_coverage hi hc h
  | enable k => cases Option.some.inj h; exact enable_coverage hc
  | fresh n =>
    simp only [rawExecute] at h
    split at h
    · cases Option.some.inj h; exact hc
    · contradiction

theorem raw_frame {w allow q s t cmd} (hi : Invariant w q s)
    (h : rawExecute w allow q s cmd = some t) : Frame s t := by
  cases cmd with
  | old cmd => exact execute_frame hi h
  | enable k =>
    cases Option.some.inj h
    unfold enableState
    split <;> exact ⟨identity_core_frame _,fun _ hm => hm⟩
  | fresh n =>
    simp only [rawExecute] at h
    split at h
    · cases Option.some.inj h; exact ⟨identity_core_frame _,fun _ hm => hm⟩
    · contradiction

theorem raw_projects_joined {w allow q legacy s t cmd}
    (hr : Paper11.JoinedCachedPublication.Reachable w legacy s.joined)
    (h : rawExecute w allow q s cmd = some t) :
    Paper11.JoinedCachedPublication.Reachable w legacy t.joined := by
  cases cmd with
  | old cmd => exact wrapper_projects_joined hr (.step .initial h)
  | enable k =>
    cases Option.some.inj h
    unfold enableState
    split <;> exact hr
  | fresh n =>
    simp only [rawExecute] at h
    split at h
    · cases Option.some.inj h; exact hr
    · contradiction

inductive Reachable (w : World) (q : Target) (cost : List Nat → Nat) (budget : Nat) (base : State) : State → Prop
  | initial : Reachable w q cost budget base base
  | step {s t cmd allow} : Reachable w q cost budget base s →
      execute w allow q cost budget s cmd = some t → Reachable w q cost budget base t

theorem reachable_invariant {w q cost budget base s} (hi : Invariant w q base)
    (hr : Reachable w q cost budget base s) : Invariant w q s := by
  induction hr with
  | initial => exact hi
  | step _ he ih => exact raw_invariant ih (execute_local he).1

theorem reachable_coverage {w q cost budget base s} (hi : Invariant w q base) (hc : Coverage q base)
    (hr : Reachable w q cost budget base s) : Coverage q s := by
  induction hr with
  | initial => exact hc
  | step hs he ih => exact raw_coverage (reachable_invariant hi hs) ih (execute_local he).1

theorem reachable_budget {w q cost budget base s} (hb : cost base.enabled ≤ budget)
    (hr : Reachable w q cost budget base s) : cost s.enabled ≤ budget := by
  cases hr with
  | initial => exact hb
  | step _ he => exact (execute_local he).2

theorem reachable_joined {w q cost budget legacy base s}
    (hb : Paper11.JoinedCachedPublication.Reachable w legacy base.joined)
    (hr : Reachable w q cost budget base s) : Paper11.JoinedCachedPublication.Reachable w legacy s.joined := by
  induction hr with
  | initial => exact hb
  | step _ he ih => exact raw_projects_joined ih (execute_local he).1

theorem reachable_frame {w q cost budget base s} (hi : Invariant w q base)
    (hr : Reachable w q cost budget base s) : Frame base s := by
  induction hr with
  | initial => exact ⟨identity_core_frame _,fun _ hm => hm⟩
  | step hs he ih =>
    have hf := raw_frame (reachable_invariant hi hs) (execute_local he).1
    exact ⟨⟨hf.core.epoch.trans ih.core.epoch,hf.core.archive.trans ih.core.archive,
      fun g hg => hf.core.owned g (ih.core.owned g hg),
      fun g hg => hf.core.acquired g (ih.core.acquired g hg)⟩,
      fun r hh => hf.records r (ih.records r hh)⟩

theorem reachable_trans {w q cost budget a b c}
    (hab : Reachable w q cost budget a b) (hbc : Reachable w q cost budget b c) :
    Reachable w q cost budget a c := by
  induction hbc with
  | initial => exact hab
  | step _ he ih => exact .step ih he

structure Result where
  ok : Bool
  state : State
  trace : List State
-- Failure retains the last committed state and all successful primitive states.
def run (w : World) (allow : Nat → Nat → Bool) (q : Target)
    (cost : List Nat → Nat) (budget : Nat) (s : State) : List Command → Result
  | [] => ⟨true,s,[]⟩
  | cmd :: rest => match execute w allow q cost budget s cmd with
    | none => ⟨false,s,[]⟩
    | some t => let out := run w allow q cost budget t rest
                ⟨out.ok,out.state,t :: out.trace⟩

def compile (q : Target) (s : State) (d : Descriptor) : List Command :=
  d.acquisition.map Command.enable ++
    [.old (.core (.acquire q.expr d.keys)),
     .fresh (s.joined.publication.core.acquired.length + 1),
     .old (.core (.adopt 0)), .old (.register 0 d.maintenance),
     .old (.select s.next),
     .old (.retire ((s.enabled ++ d.acquisition).filter (fun k => !(d.maintenance.contains k))) s.selected.toList)]
def handoff (w : World) (allow : Nat → Nat → Bool) (q : Target)
    (cost : List Nat → Nat) (budget : Nat) (s : State) (d : Descriptor) : Result :=
  run w allow q cost budget s (compile q s d)

theorem run_reachable {w allow q cost budget s cmds} :
    Reachable w q cost budget s (run w allow q cost budget s cmds).state ∧
    ∀ t ∈ (run w allow q cost budget s cmds).trace, Reachable w q cost budget s t := by
  induction cmds generalizing s with
  | nil => exact ⟨.initial,by simp [run]⟩
  | cons cmd rest ih =>
    cases he : execute w allow q cost budget s cmd with
    | none => exact ⟨by simpa [run,he] using (Reachable.initial (w := w) (q := q) (cost := cost) (budget := budget) (base := s)),by simp [run,he]⟩
    | some u =>
      have hu : Reachable w q cost budget s u := .step .initial he
      have hh := ih (s := u)
      constructor
      · simpa [run,he] using reachable_trans hu hh.1
      · intro t ht
        simp only [run,he,List.mem_cons] at ht
        rcases ht with rfl | ht
        · exact hu
        · exact reachable_trans hu (hh.2 t ht)

-- Every retained prefix, including either failure endpoint, emits a certified
-- current target value; the same statement applies to concatenated programs.
theorem prefix_assurance {w allow q cost budget legacy s cmds t}
    (hi : Invariant w q s) (hc : Coverage q s) (hb : cost s.enabled ≤ budget)
    (hj : Paper11.JoinedCachedPublication.Reachable w legacy s.joined)
    (ht : t = (run w allow q cost budget s cmds).state ∨ t ∈ (run w allow q cost budget s cmds).trace) :
    Invariant w q t ∧ Coverage q t ∧ cost t.enabled ≤ budget ∧
    t.joined.publication.archive = s.joined.publication.archive ∧
    Paper11.JoinedCachedPublication.Reachable w legacy t.joined ∧
    ∃ a r, selectedValue q t = some a ∧ r ∈ t.routes ∧
      r.ground.True w ∧ Certified r.ground ∧ UniformSupport r.ground ∧
      a.expr = q.expr ∧ a.epoch = q.epoch ∧ a.value = q.value ∧
      a.epoch = t.joined.publication.core.receiver.core.epoch := by
  have hr : Reachable w q cost budget s t := by
    rcases ht with rfl | ht
    · exact run_reachable.1
    · exact run_reachable.2 t ht
  have ti := reachable_invariant hi hr
  have tc := reachable_coverage hi hc hr
  have tj := reachable_joined hj hr
  obtain ⟨a,ha⟩ := (output_exists_iff ti).mpr tc
  obtain ⟨r,_,hm,ho,_,_,_,htrue,_,he,hep,hv,hcur,_⟩ := selected_output_truth_provenance ti ha
  have cert := joined_owned_certified tj ho
  exact ⟨ti,tc,reachable_budget hb hr,(reachable_frame hi hr).core.archive,tj,
    a,r,ha,hm,htrue,cert,certified_uniform cert,he,hep,hv,hcur⟩

-- This guard is tied to the actual derive result, not a supplied success bit.
theorem fresh_acquisition_iff {w allow s t e keys}
    (ha : Paper11.JoinedCachedPublication.acquire w allow s e keys = some t) :
    t.publication.core.acquired.length = s.publication.core.acquired.length + 1 ↔
    ∃ d g, Paper11.CachedGround.fill w allow s.cache keys = some d ∧
      Paper11.PartialGroundBridge.derive d.receiver e keys = some g ∧
      t = Paper11.JoinedCachedPublication.install s d (some g) ∧
      t.publication.core.acquired = g :: s.publication.core.acquired ∧
      t.publication.events = .acquire g :: s.publication.events := by
  obtain ⟨d,out,_,rfl,hf,hd⟩ := Paper11.JoinedCachedPublication.acquire_local ha
  cases out with
  | none =>
    constructor
    · simp [Paper11.JoinedCachedPublication.install]
    · rintro ⟨d',g,_,_,he,_⟩
      have hl := congrArg (fun j : Joined => j.publication.core.acquired.length) he
      simp [Paper11.JoinedCachedPublication.install] at hl
  | some g =>
    constructor
    · intro _; exact ⟨d,g,hf,hd,rfl,rfl,rfl⟩
    · intro _; simp [Paper11.JoinedCachedPublication.install]

-- Decoder failure is a committed acquisition-prefix state, never an old-head
-- adoption. The fresh check refuses even when an old matching ground exists.
theorem decoder_failure_guard {w allow s d e keys}
    (hf : Paper11.CachedGround.fill w allow s.cache keys = some d)
    (hd : Paper11.PartialGroundBridge.derive d.receiver e keys = none)
    (q : Target) (wrapper : State) (hw : wrapper.joined = s) :
    Paper11.JoinedCachedPublication.acquire w allow s e keys =
      some (Paper11.JoinedCachedPublication.install s d none) ∧
    rawExecute w allow q {wrapper with joined := Paper11.JoinedCachedPublication.install s d none}
      (.fresh (wrapper.joined.publication.core.acquired.length + 1)) = none := by
  refine ⟨(Paper11.JoinedCachedPublication.failed_decoder_retains_fill hf hd).1,?_⟩
  simp [rawExecute,hw,Paper11.JoinedCachedPublication.install]

#print axioms prefix_assurance
#print axioms fresh_acquisition_iff
#print axioms decoder_failure_guard
#print axioms reachable_trans
end Paper11.CapacityHandoffCompiler
