import GroundedReceiver

namespace Paper11.Temporal

abbrev World := Nat → Nat → Option Nat

inductive Claim where
  | equality : Equation → Claim
  | cell : Nat → Nat → Nat → Claim
  deriving DecidableEq

def Claim.True (w : World) : Claim → Prop
  | .equality e => e.True
  | .cell epoch key value => w epoch key = some value

structure State where
  epoch : Nat := 0
  acquired : List Claim := []
  owned : List Claim := []

def State.Sound (w : World) (s : State) : Prop :=
  (∀ c, c ∈ s.acquired → c.True w) ∧ (∀ c, c ∈ s.owned → c.True w)

inductive Step (w : World) : State → State → Prop where
  | read (s : State) (key value : Nat) (h : w s.epoch key = some value) :
      Step w s {s with acquired := .cell s.epoch key value :: s.acquired}
  | arithmetic (s : State) (term : Term) (e : Equation) (h : check term = some e) :
      Step w s {s with acquired := .equality e :: s.acquired}
  | retain (s : State) (c : Claim) (h : c ∈ s.acquired) :
      Step w s {s with acquired := c :: s.acquired}
  | adoptHistorical (s : State) (c : Claim) (h : c ∈ s.acquired) :
      Step w s {s with owned := c :: s.owned}
  | advance (s : State) (next : Nat) (h : s.epoch < next) :
      Step w s {s with epoch := next}

theorem step_sound {w : World} {s t : State} (hs : s.Sound w) (h : Step w s t) : t.Sound w := by
  rcases hs with ⟨ha,ho⟩
  cases h with
  | read key value hv =>
      constructor
      · intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with heq | hold
        · subst c; exact hv
        · exact ha c hold
      · exact ho
  | arithmetic term e he =>
      constructor
      · intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with heq | hold
        · subst c; exact Paper11.check_sound term e he
        · exact ha c hold
      · exact ho
  | retain c hc =>
      constructor
      · intro d hd
        simp only [List.mem_cons] at hd
        rcases hd with heq | hold
        · subst d; exact ha c hc
        · exact ha d hold
      · exact ho
  | adoptHistorical c hc =>
      constructor
      · exact ha
      · intro d hd
        simp only [List.mem_cons] at hd
        rcases hd with heq | hold
        · subst d; exact ha c hc
        · exact ho d hold
  | advance next hn => exact ⟨ha,ho⟩

-- A current-state request checks the episode index; archival retention does not erase it.
def currentUsable (s : State) : Claim → Bool
  | .equality _ => true
  | .cell epoch _ _ => epoch == s.epoch

theorem stale_cell_not_current (s : State) (epoch key value : Nat)
    (h : epoch ≠ s.epoch) : currentUsable s (.cell epoch key value) = false := by
  simp [currentUsable, h]

theorem current_cell_true {w : World} (s : State) (epoch key value : Nat)
    (hs : s.Sound w) (hc : Claim.cell epoch key value ∈ s.acquired)
    (hu : currentUsable s (.cell epoch key value) = true) : w s.epoch key = some value := by
  have he : epoch = s.epoch := by simpa [currentUsable] using hu
  have hv := hs.1 (.cell epoch key value) hc
  simpa [Claim.True, he] using hv

-- Actual target drift is compatible with retained truth about the earlier episode.
def driftingWorld : World := fun epoch key =>
  if key = 0 then some (if epoch = 0 then 5 else 7) else none

def retainedOld : State := {epoch := 1, acquired := [.cell 0 0 5], owned := [.cell 0 0 5]}

example : retainedOld.Sound driftingWorld := by
  constructor <;> intro c hc <;> simp [retainedOld] at hc <;>
    subst c <;> simp [Claim.True, driftingWorld]
example : currentUsable retainedOld (.cell 0 0 5) = false := by decide
example : driftingWorld retainedOld.epoch 0 ≠ some 5 := by decide
example : Step driftingWorld retainedOld {retainedOld with acquired := .cell 1 0 7 :: retainedOld.acquired} :=
  .read retainedOld 0 7 (by decide)

#print axioms step_sound
#print axioms current_cell_true
#print axioms stale_cell_not_current

end Paper11.Temporal
