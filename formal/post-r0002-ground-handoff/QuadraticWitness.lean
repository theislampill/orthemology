import Std.Internal.Rat
/- Finite exact rational arithmetic only. Std.Internal.Rat is the bundled
   computational rational representation, not Mathlib's abstract rational field.
   Every theorem below is a closed proposition proved by kernel reduction.
   No universal Bregman, convexity, properness, or source-warrant theorem is claimed. -/
open Std.Internal
namespace QuadraticWitness
abbrev V := Rat × Rat
abbrev M := (Rat × Rat) × (Rat × Rat)
def add (x y : V) : V := (x.1 + y.1, x.2 + y.2)
def sub (x y : V) : V := (x.1 - y.1, x.2 - y.2)
def scale (c : Rat) (x : V) : V := (c*x.1, c*x.2)
def dot (x y : V) : Rat := x.1*y.1 + x.2*y.2
def mv (h : M) (x : V) : V := (dot h.1 x, dot h.2 x)
def det (h : M) : Rat := h.1.1*h.2.2 - h.1.2*h.2.1
def regret (h : M) (p q : V) : Rat := dot (sub p q) (mv h (sub p q)) / 2
def gain (h : M) (p q0 q : V) : Rat := regret h p q0 - regret h p q
def q0 : V := (1/5,1/5)
def p1 : V := (3/5,1/5)
def p2 : V := (1/5,3/5)
def qA : V := (11/25,9/25)
def qB : V := (9/25,11/25)
def qI : V := (2/5,2/5)
def A : M := ((1,-1),(-1,2))
def B : M := ((2,-1),(-1,1))
def I : M := ((1,0),(0,1))
def S : M := ((3,-2),(-2,3))
def d1 : V := sub p1 q0
def d2 : V := sub p2 q0
def v : V := (1/5,1/5)
def interior (x : V) : Prop := 0 < x.1 ∧ 0 < x.2 ∧ x.1+x.2 < 1
instance (x : V) : Decidable (interior x) := inferInstanceAs (Decidable (0 < x.1 ∧ 0 < x.2 ∧ x.1+x.2 < 1))

theorem input_coordinates : d1 = (2/5,0) ∧ d2 = (0,2/5) := by decide
theorem reports_interior : interior q0 ∧ interior p1 ∧ interior p2 ∧ interior qA ∧ interior qB ∧ interior qI := by decide
theorem matrix_minor_certificates :
    A.1.2 = A.2.1 ∧ B.1.2 = B.2.1 ∧
    A.1.1 = 1 ∧ B.1.1 = 2 ∧ det A = 1 ∧ det B = 1 ∧
    0 < A.1.1 ∧ 0 < B.1.1 ∧ 0 < det A ∧ 0 < det B := by decide
theorem sum_matrix_certificate :
    add A.1 B.1 = S.1 ∧ add A.2 B.2 = S.2 ∧ S.1.1 = 3 ∧ det S = 5 ∧ 0 < S.1.1 ∧ 0 < det S := by decide
theorem A_regrets :
    regret A p1 q0 = 2/25 ∧ regret A p2 q0 = 4/25 ∧
    regret A p1 qA = 8/125 ∧ regret A p2 qA = 18/125 := by decide
theorem B_regrets :
    regret B p1 q0 = 4/25 ∧ regret B p2 q0 = 2/25 ∧
    regret B p1 qB = 18/125 ∧ regret B p2 qB = 8/125 := by decide
theorem own_score_endpoint_gains :
    gain A p1 q0 qA = 2/125 ∧ gain A p2 q0 qA = 2/125 ∧
    gain B p1 q0 qB = 2/125 ∧ gain B p2 q0 qB = 2/125 ∧ (0 : Rat) < 2/125 := by decide
theorem exact_cancellation :
    mv A d1 = (2/5,-2/5) ∧ mv B d2 = (-2/5,2/5) ∧
    add (mv A d1) (mv B d2) = (0,0) := by decide
theorem convex_cancellation_weights :
    (0 : Rat) < 1/2 ∧ (1/2 : Rat) + 1/2 = 1 ∧
    add (scale (1/2) (mv A d1)) (scale (1/2) (mv B d2)) = (0,0) := by decide
theorem identity_direction_certificate :
    mv I d1 = d1 ∧ mv I d2 = d2 ∧ add q0 v = qI ∧
    dot d1 v = 2/25 ∧ dot d2 v = 2/25 ∧ dot v (mv I v) = 2/25 ∧
    (0 : Rat) < 2/25 ∧ dot (sub d1 v) v = 0 ∧ dot (sub d2 v) v = 0 ∧
    scale (1/2) (add d1 d2) = v := by decide
theorem identity_endpoint_gains :
    regret I p1 q0 = 2/25 ∧ regret I p2 q0 = 2/25 ∧
    regret I p1 qI = 1/25 ∧ regret I p2 qI = 1/25 ∧
    gain I p1 q0 qI = 1/25 ∧ gain I p2 q0 qI = 1/25 ∧ (0 : Rat) < 1/25 := by decide
theorem identity_midpoint_gains :
    gain I p1 q0 (add q0 (scale (1/2) v)) = 3/100 ∧
    gain I p2 q0 (add q0 (scale (1/2) v)) = 3/100 := by decide
theorem fixed_identity_report_fails_selected_scores :
    regret A p1 qI - regret A p1 q0 = 1/50 ∧
    regret B p2 qI - regret B p2 q0 = 1/50 ∧ (0 : Rat) < 1/50 := by decide

#print input_coordinates
#print axioms input_coordinates

#print reports_interior
#print axioms reports_interior

#print matrix_minor_certificates
#print axioms matrix_minor_certificates

#print sum_matrix_certificate
#print axioms sum_matrix_certificate

#print A_regrets
#print axioms A_regrets

#print B_regrets
#print axioms B_regrets

#print own_score_endpoint_gains
#print axioms own_score_endpoint_gains

#print exact_cancellation
#print axioms exact_cancellation

#print convex_cancellation_weights
#print axioms convex_cancellation_weights

#print identity_direction_certificate
#print axioms identity_direction_certificate

#print identity_endpoint_gains
#print axioms identity_endpoint_gains

#print identity_midpoint_gains
#print axioms identity_midpoint_gains

#print fixed_identity_report_fails_selected_scores
#print axioms fixed_identity_report_fails_selected_scores

end QuadraticWitness
