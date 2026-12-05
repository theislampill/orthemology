import GroundedReceiver

/- A separate receiving implementation. The inherited Expr, Term, evaluator,
   checker, and proveEval are unchanged. No runtime cost model is asserted. -/
namespace Paper11.SinglePassFallback

/-- One structural recursion jointly returns the value and its certificate.
Each recursive child result is bound once; this definition never calls Expr.eval. -/
def certify : Expr → Nat × Term
  | .numeral n => (n, .refl (.numeral n))
  | .add a b =>
      let (av, ap) := certify a
      let (bv, bp) := certify b
      let v := av + bv
      (v, .trans (.congrAdd ap bp) (.addEval av bv v))
  | .mul a b =>
      let (av, ap) := certify a
      let (bv, bp) := certify b
      let v := av * bv
      (v, .trans (.congrMul ap bp) (.mulEval av bv v))

/-- Exact equality, not merely observational checker equivalence. -/
theorem certify_eq (e : Expr) : certify e = (e.eval, proveEval e) := by
  induction e with
  | numeral n => rfl
  | add a b ha hb => simp [certify, ha, hb, Expr.eval, proveEval]
  | mul a b ha hb => simp [certify, ha, hb, Expr.eval, proveEval]

theorem certify_value (e : Expr) : (certify e).1 = e.eval := by
  rw [certify_eq]

theorem certify_term (e : Expr) : (certify e).2 = proveEval e := by
  rw [certify_eq]

/-- The exact inherited checker accepts the returned pair. -/
theorem certify_checks (e : Expr) :
    check (certify e).2 = some (e, .numeral (certify e).1) := by
  rw [certify_eq]
  exact proveEval_checks e

theorem certify_sound (e : Expr) :
    Equation.True (e, .numeral (certify e).1) :=
  check_sound _ _ (certify_checks e)

/-- A method compatible with the unchanged receiver interface. -/
def method (domain : List Expr) : Method :=
  ⟨domain, fun e => (certify e).2⟩

theorem method_valid (domain : List Expr) : (method domain).Valid := by
  intro e _
  exact ⟨(certify e).1, certify_checks e⟩

/-- Expr constructors, excluding the bit length of numeral payloads. -/
def exprNodes : Expr → Nat
  | .numeral _ => 1
  | .add a b | .mul a b => 1 + exprNodes a + exprNodes b

def leafCount : Expr → Nat
  | .numeral _ => 1
  | .add a b | .mul a b => leafCount a + leafCount b

/-- Term constructors only: refl counts as one. Its embedded Expr is excluded
here and counted separately by embeddedExprNodes. Nat payload bits are excluded. -/
def termNodes : Term → Nat
  | .refl _ | .numeralEq _ _ | .addEval _ _ _ | .mulEval _ _ _ => 1
  | .symm p => 1 + termNodes p
  | .trans p q | .congrAdd p q | .congrMul p q =>
      1 + termNodes p + termNodes q

/-- Expr constructors physically present as refl payloads, counted separately
from Term constructors. Other Term constructors contain Nat or Term payloads. -/
def embeddedExprNodes : Term → Nat
  | .refl e => exprNodes e
  | .numeralEq _ _ | .addEval _ _ _ | .mulEval _ _ _ => 0
  | .symm p => embeddedExprNodes p
  | .trans p q | .congrAdd p q | .congrMul p q =>
      embeddedExprNodes p + embeddedExprNodes q

theorem exprNodes_leafCount (e : Expr) : exprNodes e + 1 = 2 * leafCount e := by
  induction e with
  | numeral n => rfl
  | add a b ha hb => simp only [exprNodes, leafCount]; omega
  | mul a b ha hb => simp only [exprNodes, leafCount]; omega

theorem proveEval_termNodes_succ (e : Expr) :
    termNodes (proveEval e) + 1 = 2 * exprNodes e := by
  induction e with
  | numeral n => rfl
  | add a b ha hb => simp only [proveEval, termNodes, exprNodes]; omega
  | mul a b ha hb => simp only [proveEval, termNodes, exprNodes]; omega

theorem proveEval_termNodes (e : Expr) :
    termNodes (proveEval e) = 2 * exprNodes e - 1 := by
  have h := proveEval_termNodes_succ e
  omega

theorem proveEval_embeddedExprNodes (e : Expr) :
    embeddedExprNodes (proveEval e) = leafCount e := by
  induction e with
  | numeral n => rfl
  | add a b ha hb => simp [proveEval, embeddedExprNodes, leafCount, ha, hb]
  | mul a b ha hb => simp [proveEval, embeddedExprNodes, leafCount, ha, hb]

theorem certify_termNodes (e : Expr) :
    termNodes (certify e).2 = 2 * exprNodes e - 1 := by
  rw [certify_term]
  exact proveEval_termNodes e

theorem certify_embeddedExprNodes (e : Expr) :
    embeddedExprNodes (certify e).2 = leafCount e := by
  rw [certify_term]
  exact proveEval_embeddedExprNodes e

/-- Product over numeral occurrences, not distinct numeral values. -/
def leafProduct : Expr → Nat
  | .numeral n => n + 1
  | .add a b | .mul a b => leafProduct a * leafProduct b

/-- Every input numeral is strictly below 2^M. This permits M=0 and numeral 0. -/
def NumeralsBelow (M : Nat) : Expr → Prop
  | .numeral n => n < 2 ^ M
  | .add a b | .mul a b => NumeralsBelow M a ∧ NumeralsBelow M b

private theorem add_succ_le_product (a b : Nat) :
    a + b + 1 ≤ (a + 1) * (b + 1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

private theorem mul_succ_le_product (a b : Nat) :
    a * b + 1 ≤ (a + 1) * (b + 1) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem eval_succ_le_leafProduct (e : Expr) : e.eval + 1 ≤ leafProduct e := by
  induction e with
  | numeral n => exact Nat.le_refl _
  | add a b ha hb =>
      exact Nat.le_trans (add_succ_le_product a.eval b.eval) (Nat.mul_le_mul ha hb)
  | mul a b ha hb =>
      exact Nat.le_trans (mul_succ_le_product a.eval b.eval) (Nat.mul_le_mul ha hb)

theorem leafProduct_le_pow (M : Nat) (e : Expr) (h : NumeralsBelow M e) :
    leafProduct e ≤ 2 ^ (M * leafCount e) := by
  induction e with
  | numeral n => simpa [leafProduct, leafCount] using h
  | add a b ha hb =>
      have hm := Nat.mul_le_mul (ha h.1) (hb h.2)
      simpa [leafProduct, leafCount, Nat.mul_add, Nat.pow_add] using hm
  | mul a b ha hb =>
      have hm := Nat.mul_le_mul (ha h.1) (hb h.2)
      simpa [leafProduct, leafCount, Nat.mul_add, Nat.pow_add] using hm

theorem eval_succ_le_pow (M : Nat) (e : Expr) (h : NumeralsBelow M e) :
    e.eval + 1 ≤ 2 ^ (M * leafCount e) :=
  Nat.le_trans (eval_succ_le_leafProduct e) (leafProduct_le_pow M e h)

theorem certify_value_lt_pow (M : Nat) (e : Expr) (h : NumeralsBelow M e) :
    (certify e).1 < 2 ^ (M * leafCount e) := by
  rw [certify_value]
  exact eval_succ_le_pow M e h

#print axioms certify_eq
#print axioms certify_value
#print axioms certify_term
#print axioms certify_checks
#print axioms certify_sound
#print axioms method_valid
#print axioms exprNodes_leafCount
#print axioms proveEval_termNodes_succ
#print axioms proveEval_termNodes
#print axioms proveEval_embeddedExprNodes
#print axioms certify_termNodes
#print axioms certify_embeddedExprNodes
#print axioms eval_succ_le_leafProduct
#print axioms leafProduct_le_pow
#print axioms eval_succ_le_pow
#print axioms certify_value_lt_pow
end Paper11.SinglePassFallback
