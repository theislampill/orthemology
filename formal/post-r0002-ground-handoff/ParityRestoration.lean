import Init

/-!
Conditional finite-bit restoration algebra only. Both streams below are the SAME
list of valid target indices. This premise does not authenticate real receipts.
No theorem here concerns actuator permission, physical callback effects, the
Python implementation, memory lower bounds, or epistemic/human warrant.
-/
namespace ParityRestoration

abbrev State (n : Nat) := Fin n → Bool

def zero (n : Nat) : State n := fun _ => false

def xor {n : Nat} (s m : State n) : State n :=
  fun i => Bool.xor (s i) (m i)

def toggle {n : Nat} (s : State n) (target : Fin n) : State n :=
  fun i => if i = target then !(s i) else s i

/-- Execute a chronological list of target-bit complement operations. -/
def run {n : Nat} (s : State n) : List (Fin n) → State n
  | [] => s
  | target :: rest => run (toggle s target) rest

/-- Complementing the same coordinate in both operands preserves their XOR. -/
theorem toggle_xor {n : Nat} (s m : State n) (target : Fin n) :
    xor (toggle s target) (toggle m target) = xor s m := by
  funext i
  by_cases h : i = target
  · simp only [xor, toggle, if_pos h]
    cases s i <;> cases m i <;> rfl
  · simp only [xor, toggle, if_neg h]

/-- General paired-stream invariant, allowing arbitrary starting mask. -/
theorem same_stream_xor {n : Nat} (targets : List (Fin n))
    (s m : State n) : xor (run s targets) (run m targets) = xor s m := by
  induction targets generalizing s m with
  | nil => rfl
  | cons target rest ih =>
    change xor (run (toggle s target) rest) (run (toggle m target) rest) = xor s m
    rw [ih, toggle_xor]

/-- Main theorem: final state XOR the zero-initialized receipt mask is initial. -/
theorem restoration {n : Nat} (initial : State n) (targets : List (Fin n)) :
    xor (run initial targets) (run (zero n) targets) = initial := by
  rw [same_stream_xor]
  funext i
  change Bool.xor (initial i) false = initial i
  cases initial i <;> rfl

/-- Equality transports through any pure observation of the restored bit vector.
This is an equality corollary, not a proof of any external task's semantics. -/
theorem observation_transport {n : Nat} {Result : Sort u}
    (observe : State n → Result) (initial : State n) (targets : List (Fin n)) :
    observe (xor (run initial targets) (run (zero n) targets)) = observe initial :=
  congrArg observe (restoration initial targets)

#print toggle_xor
#print same_stream_xor
#print restoration
#print observation_transport
#print axioms toggle_xor
#print axioms same_stream_xor
#print axioms restoration
#print axioms observation_transport

end ParityRestoration
