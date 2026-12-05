import TemporalGrounds

namespace Paper11.Guarded

open Paper11.Temporal

-- Public requests cannot inject an arbitrary acquired claim.
inductive Command where
  | read : Nat → Command
  | calculate : Term → Command
  | retain : Nat → Command
  | adoptHistorical : Nat → Command
  | reportCurrent : Nat → Command
  | advance : Nat → Command

inductive Payload where
  | equality : Equation → Payload
  | cell : Nat → Nat → Payload
  deriving DecidableEq

structure Report where
  issuedAt : Nat
  payload : Payload
  deriving DecidableEq

def Report.True (w : World) (r : Report) : Prop :=
  match r.payload with
  | .equality e => e.True
  | .cell key value => w r.issuedAt key = some value

structure State where
  core : Temporal.State := {}
  reports : List Report := []

def State.Sound (w : World) (s : State) : Prop :=
  s.core.Sound w ∧ ∀ r, r ∈ s.reports → r.True w

-- An explicit, total index lookup. Negative indices do not exist in Nat.
def lookup : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n+1 => lookup xs n

theorem lookup_mem {xs : List α} {i : Nat} {a : α}
    (h : lookup xs i = some a) : a ∈ xs := by
  induction xs generalizing i with
  | nil => simp [lookup] at h
  | cons x xs ih =>
      cases i with
      | zero => simp [lookup] at h; subst a; simp
      | succ n => exact List.mem_cons_of_mem x (ih h)

-- This decoder converts historical claims only when their time scope matches.
def currentPayload (epoch : Nat) : Temporal.Claim → Option Payload
  | .equality e => some (.equality e)
  | .cell old key value => if old = epoch then some (.cell key value) else none

def execute (w : World) (s : State) : Command → Option State
  | .read key => match w s.core.epoch key with
    | none => none
    | some value => some {s with core := {s.core with acquired := .cell s.core.epoch key value :: s.core.acquired}}
  | .calculate term => match check term with
    | none => none
    | some e => some {s with core := {s.core with acquired := .equality e :: s.core.acquired}}
  | .retain i => match lookup s.core.acquired i with
    | none => none
    | some c => some {s with core := {s.core with acquired := c :: s.core.acquired}}
  | .adoptHistorical i => match lookup s.core.acquired i with
    | none => none
    | some c => some {s with core := {s.core with owned := c :: s.core.owned}}
  | .reportCurrent i => match lookup s.core.acquired i with
    | none => none
    | some c => match currentPayload s.core.epoch c with
      | none => none
      | some p => some {s with reports := ⟨s.core.epoch,p⟩ :: s.reports}
  | .advance next => if s.core.epoch < next then some {s with core := {s.core with epoch := next}} else none

theorem payload_sound {w : World} {epoch : Nat} {c : Temporal.Claim} {p : Payload}
    (hc : c.True w) (hp : currentPayload epoch c = some p) :
    (Report.mk epoch p).True w := by
  cases c with
  | equality e => simp [currentPayload] at hp; subst p; exact hc
  | cell old key value =>
      by_cases he : old = epoch
      · simp [currentPayload,he] at hp; subst p; subst old; exact hc
      · simp [currentPayload,he] at hp

theorem execute_sound {w : World} {s t : State} (hs : s.Sound w)
    (cmd : Command) (h : execute w s cmd = some t) : t.Sound w := by
  rcases hs with ⟨hcore,hr⟩
  cases cmd with
  | read key =>
      cases hv : w s.core.epoch key with
      | none => simp [execute,hv] at h
      | some value =>
          simp [execute,hv] at h; subst t
          exact ⟨Temporal.step_sound hcore (.read s.core key value hv), hr⟩
  | calculate term =>
      cases hc : check term with
      | none => simp [execute,hc] at h
      | some e =>
          simp [execute,hc] at h; subst t
          exact ⟨Temporal.step_sound hcore (.arithmetic s.core term e hc), hr⟩
  | retain i =>
      cases hl : lookup s.core.acquired i with
      | none => simp [execute,hl] at h
      | some c =>
          simp [execute,hl] at h; subst t
          exact ⟨Temporal.step_sound hcore (.retain s.core c (lookup_mem hl)),hr⟩
  | adoptHistorical i =>
      cases hl : lookup s.core.acquired i with
      | none => simp [execute,hl] at h
      | some c =>
          simp [execute,hl] at h; subst t
          exact ⟨Temporal.step_sound hcore (.adoptHistorical s.core c (lookup_mem hl)),hr⟩
  | reportCurrent i =>
      cases hl : lookup s.core.acquired i with
      | none => simp [execute,hl] at h
      | some c =>
          cases hp : currentPayload s.core.epoch c with
          | none => simp [execute,hl,hp] at h
          | some p =>
              simp [execute,hl,hp] at h; subst t
              refine ⟨hcore,?_⟩
              intro r hm
              simp only [List.mem_cons] at hm
              rcases hm with he | hold
              · subst r; exact payload_sound (hcore.1 c (lookup_mem hl)) hp
              · exact hr r hold
  | advance next =>
      by_cases he : s.core.epoch < next
      · simp [execute,he] at h; subst t
        exact ⟨Temporal.step_sound hcore (.advance s.core next he),hr⟩
      · simp [execute,he] at h

def run (w : World) : State → List Command → Option State
  | s, [] => some s
  | s, c::cs => (execute w s c).bind (fun t => run w t cs)

theorem run_sound {w : World} {s t : State} (hs : s.Sound w)
    (cs : List Command) (h : run w s cs = some t) : t.Sound w := by
  induction cs generalizing s with
  | nil => simp [run] at h; subst t; exact hs
  | cons c cs ih =>
      cases hx : execute w s c with
      | none => simp [run,hx] at h
      | some u =>
          simp [run,hx] at h
          exact ih (execute_sound hs c hx) h

theorem empty_sound (w : World) : ({} : State).Sound w := by
  constructor
  · constructor <;> intro c hc <;> simp at hc
  · intro r hr; simp at hr

theorem issued_report_true {w : World} {s : State} (cs : List Command)
    (h : run w {} cs = some s) (r : Report) (hr : r ∈ s.reports) : r.True w :=
  (run_sound (empty_sound w) cs h).2 r hr

-- Concrete successful acquisition/report; stale current use fails closed.
example : run Temporal.driftingWorld {} [.read 0,.advance 1,.reportCurrent 0] = none := by rfl
example : ∃ s, run Temporal.driftingWorld {} [.read 0,.advance 1,.adoptHistorical 0] = some s := by
  exact ⟨{core := {epoch := 1,acquired := [.cell 0 0 5],owned := [.cell 0 0 5]}}, rfl⟩
example : ∃ s, run Temporal.driftingWorld {} [.read 0,.advance 1,.read 0,.reportCurrent 0] = some s ∧
    Report.mk 1 (.cell 0 7) ∈ s.reports := by
  exact ⟨{core := {epoch := 1,acquired := [.cell 1 0 7,.cell 0 0 5]},reports := [⟨1,.cell 0 7⟩]},rfl,by simp⟩
example : execute Temporal.driftingWorld {} (.reportCurrent 0) = none := by rfl
example : execute Temporal.driftingWorld {} (.advance 0) = none := by rfl

-- Local construction does not require every unrelated old claim to be sound.
theorem fresh_read_report (w : World) (s : State) (key value : Nat)
    (hv : w s.core.epoch key = some value) :
    ∃ t, run w s [.read key,.reportCurrent 0] = some t ∧
      t.reports = Report.mk s.core.epoch (.cell key value) :: s.reports ∧
      (Report.mk s.core.epoch (.cell key value)).True w ∧
      t.core.acquired = .cell s.core.epoch key value :: s.core.acquired ∧
      t.core.owned = s.core.owned := by
  let t : State := {s with
    core := {s.core with acquired := .cell s.core.epoch key value :: s.core.acquired}
    reports := Report.mk s.core.epoch (.cell key value) :: s.reports}
  refine ⟨t,?_,rfl,hv,rfl,rfl⟩
  simp [run,execute,hv,lookup,currentPayload,t]

theorem fresh_calculation_report (w : World) (s : State) (term : Term) (e : Equation)
    (hc : check term = some e) :
    ∃ t, run w s [.calculate term,.reportCurrent 0] = some t ∧
      t.reports = Report.mk s.core.epoch (.equality e) :: s.reports ∧
      (Report.mk s.core.epoch (.equality e)).True w ∧
      t.core.acquired = .equality e :: s.core.acquired ∧
      t.core.owned = s.core.owned := by
  let t : State := {s with
    core := {s.core with acquired := .equality e :: s.core.acquired}
    reports := Report.mk s.core.epoch (.equality e) :: s.reports}
  refine ⟨t,?_,rfl,check_sound term e hc,rfl,rfl⟩
  simp [run,execute,hc,lookup,currentPayload,t]

-- A blocked command retains the successful prefix state for recovery/audit.
inductive Outcome where
  | completed : State → Outcome
  | blocked : State → Command → List Command → Outcome

def Outcome.state : Outcome → State
  | .completed s => s
  | .blocked s _ _ => s

def runPreserving (w : World) : State → List Command → Outcome
  | s, [] => .completed s
  | s, c::cs => match execute w s c with
    | none => .blocked s c cs
    | some t => runPreserving w t cs

theorem runPreserving_sound {w : World} (s : State) (hs : s.Sound w)
    (cs : List Command) : (runPreserving w s cs).state.Sound w := by
  induction cs generalizing s with
  | nil => exact hs
  | cons c cs ih =>
      cases hx : execute w s c with
      | none => simpa [runPreserving,hx,Outcome.state] using hs
      | some t => simpa [runPreserving,hx] using ih t (execute_sound hs c hx)

theorem blocked_preserves_state {w : World} (s : State) (c : Command)
    (cs : List Command) (h : execute w s c = none) :
    runPreserving w s (c::cs) = .blocked s c cs := by
  simp [runPreserving,h]

example : (runPreserving Temporal.driftingWorld {}
    [.read 0,.advance 1,.reportCurrent 0]).state.core.acquired = [.cell 0 0 5] := rfl
example : (runPreserving Temporal.driftingWorld {}
    [.read 0,.advance 1,.reportCurrent 0]).state.core.epoch = 1 := rfl

#print axioms fresh_read_report
#print axioms fresh_calculation_report
#print axioms runPreserving_sound
#print axioms blocked_preserves_state
#print axioms execute_sound
#print axioms run_sound
#print axioms issued_report_true
end Paper11.Guarded
