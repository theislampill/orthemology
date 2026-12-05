import GroundedReceiver

/- Receiving composition only. Checker, evaluator, state and transition semantics
   are inherited unchanged from Paper11.GroundedReceiver. -/
namespace Paper11.ProposalFallback

structure Checked (e : Expr) where
  value : Nat
  term : Term
  checks : check term = some (e, .numeral value)

/-- Reject malformed terms, wrong left-hand tasks, and nonnumeral outputs. -/
def qualify (e : Expr) (p : Term) : Option (Checked e) :=
  match h : check p with
  | some (lhs, .numeral n) =>
      if he : lhs = e then some ⟨n, p, by simpa [he] using h⟩ else none
  | _ => none

/-- At most `budget` list entries are inspected, in order; rejection is pure. -/
def search (e : Expr) : Nat → List Term → Option (Checked e)
  | 0, _ => none
  | _ + 1, [] => none
  | b + 1, p :: ps =>
      match qualify e p with
      | some q => some q
      | none => search e b ps

/-- Exhaustion uses the inherited constructive evaluator, without a new axiom. -/
def select (e : Expr) (budget : Nat) (proposals : List Term) : Checked e :=
  match search e budget proposals with
  | some q => q
  | none => ⟨e.eval, proveEval e, proveEval_checks e⟩

theorem selected_checks (e : Expr) (b : Nat) (ps : List Term) :
    check (select e b ps).term = some (e, .numeral (select e b ps).value) :=
  (select e b ps).checks

theorem selected_true (e : Expr) (b : Nat) (ps : List Term) :
    Equation.True (e, .numeral (select e b ps).value) :=
  check_sound _ _ (selected_checks e b ps)

theorem selected_value (e : Expr) (b : Nat) (ps : List Term) :
    (select e b ps).value = e.eval := (selected_true e b ps).symm

/-- Taking the budget-sized prefix does not change search. -/
theorem search_take (e : Expr) (b : Nat) (ps : List Term) :
    search e b (ps.take b) = search e b ps := by
  induction b generalizing ps with
  | zero => rfl
  | succ b ih =>
      cases ps with
      | nil => rfl
      | cons p ps =>
          simp only [List.take_succ_cons, search]
          cases qualify e p with
          | none => exact ih ps
          | some q => rfl

/-- An accounting shadow of search: one check per inspected list entry. -/
def inspections (e : Expr) : Nat → List Term → Nat
  | 0, _ => 0
  | _ + 1, [] => 0
  | b + 1, p :: ps =>
      match qualify e p with
      | some _ => 1
      | none => 1 + inspections e b ps

theorem inspections_le_budget (e : Expr) (b : Nat) (ps : List Term) :
    inspections e b ps ≤ b := by
  induction b generalizing ps with
  | zero => simp [inspections]
  | succ b ih =>
      cases ps with
      | nil => simp [inspections]
      | cons p ps =>
          simp only [inspections]
          cases qualify e p with
          | some q => simp
          | none => simp only; have h := ih ps; omega

theorem exhausted_uses_inherited (e : Expr) (b : Nat) (ps : List Term)
    (h : search e b ps = none) : (select e b ps).term = proveEval e := by
  simp [select, h]

def method (e : Expr) (b : Nat) (ps : List Term) : Method :=
  ⟨[e], fun x => (select x b ps).term⟩

theorem method_valid (e : Expr) (b : Nat) (ps : List Term) :
    (method e b ps).Valid := by
  intro x _
  exact ⟨(select x b ps).value, selected_checks x b ps⟩

def claim (e : Expr) (b : Nat) (ps : List Term) : Claim :=
  .equality (e, .numeral (select e b ps).value)

def installed (s : State) (e : Expr) (b : Nat) (ps : List Term) : State :=
  { s with methods := method e b ps :: s.methods }

def executed (s : State) (e : Expr) (b : Nat) (ps : List Term) : State :=
  { installed s e b ps with acquired := claim e b ps :: s.acquired }

/-- Concrete install, execute, adopt output, retaining both old archive tails. -/
def receive (s : State) (e : Expr) (b : Nat) (ps : List Term) : State :=
  { executed s e b ps with owned := claim e b ps :: s.owned }

theorem receive_run (world : Nat → Option Nat) (s : State) (e : Expr)
    (b : Nat) (ps : List Term) : Run world s (receive s e b ps) := by
  have hi : Step world s (installed s e b ps) :=
    .install s (method e b ps) (method_valid e b ps)
  have hx : Step world (installed s e b ps) (executed s e b ps) :=
    .execute (installed s e b ps) (method e b ps) e (select e b ps).value
      (by simp [installed]) (by simp [method]) (selected_checks e b ps)
  have ha : Step world (executed s e b ps) (receive s e b ps) :=
    .adopt (executed s e b ps) (claim e b ps) (by simp [executed])
  exact .next (.next (.next (.refl s) hi) hx) ha

theorem new_owned (s : State) (e : Expr) (b : Nat) (ps : List Term) :
    claim e b ps ∈ (receive s e b ps).owned := by simp [receive]

theorem new_owned_true (world : Nat → Option Nat) (e : Expr)
    (b : Nat) (ps : List Term) : (claim e b ps).True world :=
  selected_true e b ps

theorem acquired_tail (s : State) (e : Expr) (b : Nat) (ps : List Term) :
    (receive s e b ps).acquired.tail = s.acquired := rfl

theorem owned_tail (s : State) (e : Expr) (b : Nat) (ps : List Term) :
    (receive s e b ps).owned.tail = s.owned := rfl

theorem old_acquired_preserved (s : State) (e : Expr) (b : Nat) (ps : List Term)
    (c : Claim) (h : c ∈ s.acquired) : c ∈ (receive s e b ps).acquired :=
  List.mem_cons_of_mem _ h

theorem old_owned_preserved (s : State) (e : Expr) (b : Nat) (ps : List Term)
    (c : Claim) (h : c ∈ s.owned) : c ∈ (receive s e b ps).owned :=
  List.mem_cons_of_mem _ h

#print axioms selected_checks
#print axioms selected_true
#print axioms selected_value
#print axioms search_take
#print axioms inspections_le_budget
#print axioms exhausted_uses_inherited
#print axioms method_valid
#print axioms receive_run
#print axioms new_owned
#print axioms new_owned_true
#print axioms acquired_tail
#print axioms owned_tail
#print axioms old_acquired_preserved
#print axioms old_owned_preserved
end Paper11.ProposalFallback
