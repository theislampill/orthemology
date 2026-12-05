import formal.footprint.FootprintReceiver
import CornerValueSupport

/-!
Direct structural flatness for the unchanged Paper 11 five-constructor evaluator.
Only returned values are claimed. No polynomial normalizer, Python decoder,
interval parser, acquisition adapter, or permission property is assumed or proved.
-/

namespace Paper11.StructuralCellFlatness
open Paper11.Footprint Paper11.CornerValueSupport

def LeOn (keys : List Nat) (a c : World) : Prop :=
  ∀ k, k ∈ keys → a k ≤ c k

-- A coordinate is fixed across all three worlds, or is strictly increased
-- from a to c and remains positive at x. x need not lie between a and c.
def CellSpan (keys : List Nat) (a c x : World) : Prop :=
  ∀ k, k ∈ keys →
    (a k = c k ∧ x k = a k) ∨ (0 < a k ∧ a k < c k ∧ 0 < x k)

theorem CellSpan.le {keys : List Nat} {a c x : World}
    (span : CellSpan keys a c x) : LeOn keys a c := by
  intro k hk
  rcases span k hk with ⟨hac, _⟩ | ⟨_, hac, _⟩ <;> omega

theorem CellSpan.sameZero_ac {keys : List Nat} {a c x : World}
    (span : CellSpan keys a c x) : SameZero keys a c := by
  intro k hk
  rcases span k hk with ⟨hac, _⟩ | ⟨ha, hac, _⟩ <;> omega

theorem CellSpan.sameZero_ax {keys : List Nat} {a c x : World}
    (span : CellSpan keys a c x) : SameZero keys a x := by
  intro k hk
  rcases span k hk with ⟨_, hxa⟩ | ⟨ha, _, hx⟩ <;> omega

theorem same_zero_monotone (e : Expr) (a c : World)
    (le : LeOn (readKeys e) a c) (pattern : SameZero (readKeys e) a c) :
    (evaluate e a).1 ≤ (evaluate e c).1 := by
  induction e with
  | lit n => exact Nat.le_refl n
  | read k => exact le k (by simp [readKeys])
  | add p q ip iq =>
    have lp : LeOn (readKeys p) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have lq : LeOn (readKeys q) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have pp := sameZero_mono pattern (by intro k hk; simp [readKeys, hk] :
      ∀ k, k ∈ readKeys p → k ∈ readKeys (.add p q))
    have pq := sameZero_mono pattern (by intro k hk; simp [readKeys, hk] :
      ∀ k, k ∈ readKeys q → k ∈ readKeys (.add p q))
    exact Nat.add_le_add (ip lp pp) (iq lq pq)
  | mul p q ip iq =>
    have lp : LeOn (readKeys p) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have lq : LeOn (readKeys q) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have pp := sameZero_mono pattern (by intro k hk; simp [readKeys, hk] :
      ∀ k, k ∈ readKeys p → k ∈ readKeys (.mul p q))
    have pq := sameZero_mono pattern (by intro k hk; simp [readKeys, hk] :
      ∀ k, k ∈ readKeys q → k ∈ readKeys (.mul p q))
    exact Nat.mul_le_mul (ip lp pp) (iq lq pq)
  | ifZero guard p q _ ip iq =>
    have pg : SameZero (readKeys guard) a c :=
      sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pp : SameZero (readKeys p) a c :=
      sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pq : SameZero (readKeys q) a c :=
      sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have lp : LeOn (readKeys p) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have lq : LeOn (readKeys q) a c := by
      intro k hk; exact le k (by simp [readKeys, hk])
    have hg := zero_pattern guard a c pg
    by_cases hz : (evaluate guard a).1 = 0
    · simpa [evaluate, hz, hg.mp hz] using ip lp pp
    · have hc : (evaluate guard c).1 ≠ 0 := fun z => hz (hg.mpr z)
      simpa [evaluate, hz, hc] using iq lq pq

theorem positive_product_eq_factors {p q r s : Nat}
    (hp : 0 < p) (hq : 0 < q) (hpr : p ≤ r) (hqs : q ≤ s)
    (equal : p * q = r * s) : p = r ∧ q = s := by
  constructor
  · by_cases h : p = r
    · exact h
    · have lt : p < r := by omega
      have strict := Nat.mul_lt_mul_of_lt_of_le' lt hqs hq
      omega
  · by_cases h : q = s
    · exact h
    · have lt : q < s := by omega
      have strict := Nat.mul_lt_mul_of_le_of_lt' hpr lt hp
      omega

theorem cell_flatness (e : Expr) (a c x : World)
    (span : CellSpan (readKeys e) a c x)
    (equal : (evaluate e a).1 = (evaluate e c).1) :
    (evaluate e x).1 = (evaluate e a).1 := by
  induction e with
  | lit n => rfl
  | read k =>
    have hk := span k (by simp [readKeys])
    simp only [evaluate] at equal ⊢
    rcases hk with ⟨_, hxa⟩ | ⟨_, hac, _⟩
    · exact hxa
    · omega
  | add p q ip iq =>
    have sp : CellSpan (readKeys p) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have sq : CellSpan (readKeys q) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have lp := same_zero_monotone p a c sp.le sp.sameZero_ac
    have lq := same_zero_monotone q a c sq.le sq.sameZero_ac
    have ep : (evaluate p a).1 = (evaluate p c).1 := by
      simp only [evaluate] at equal; omega
    have eq : (evaluate q a).1 = (evaluate q c).1 := by
      simp only [evaluate] at equal; omega
    simp only [evaluate, ip sp ep, iq sq eq]
  | mul p q ip iq =>
    have sp : CellSpan (readKeys p) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have sq : CellSpan (readKeys q) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    by_cases zp : (evaluate p a).1 = 0
    · simp [evaluate, zp, (zero_pattern p a x sp.sameZero_ax).mp zp]
    by_cases zq : (evaluate q a).1 = 0
    · simp [evaluate, zq, (zero_pattern q a x sq.sameZero_ax).mp zq]
    have hp := Nat.pos_of_ne_zero zp
    have hq := Nat.pos_of_ne_zero zq
    have lp := same_zero_monotone p a c sp.le sp.sameZero_ac
    have lq := same_zero_monotone q a c sq.le sq.sameZero_ac
    have factors := positive_product_eq_factors hp hq lp lq equal
    simp only [evaluate, ip sp factors.1, iq sq factors.2]
  | ifZero guard p q _ ip iq =>
    have sg : CellSpan (readKeys guard) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have sp : CellSpan (readKeys p) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have sq : CellSpan (readKeys q) a c x := by
      intro k hk; exact span k (by simp [readKeys, hk])
    have gac := zero_pattern guard a c sg.sameZero_ac
    have gax := zero_pattern guard a x sg.sameZero_ax
    by_cases hz : (evaluate guard a).1 = 0
    · have ep : (evaluate p a).1 = (evaluate p c).1 := by
        simpa [evaluate, hz, gac.mp hz] using equal
      simpa [evaluate, hz, gax.mp hz] using ip sp ep
    · have hc : (evaluate guard c).1 ≠ 0 := fun z => hz (gac.mpr z)
      have hx : (evaluate guard x).1 ≠ 0 := fun z => hz (gax.mpr z)
      have eq : (evaluate q a).1 = (evaluate q c).1 := by
        simpa [evaluate, hz, hc] using equal
      simpa [evaluate, hz, hx] using iq sq eq

def oneStep (a : World) (varying : List Nat) : World :=
  fun k => if k ∈ varying then a k + 1 else a k

-- Nonvarying keys are fixed, including any fixed zero coordinates.
def PositiveCell (keys varying : List Nat) (a x : World) : Prop :=
  ∀ k, k ∈ keys →
    (k ∈ varying → 0 < x k) ∧ (k ∉ varying → x k = a k)

theorem one_step_iff_positive_cell_constant (e : Expr) (a : World)
    (varying : List Nat)
    (positive : ∀ k, k ∈ readKeys e → k ∈ varying → 0 < a k) :
    (evaluate e (oneStep a varying)).1 = (evaluate e a).1 ↔
      ∀ x, PositiveCell (readKeys e) varying a x →
        (evaluate e x).1 = (evaluate e a).1 := by
  constructor
  · intro equal x member
    apply cell_flatness e a (oneStep a varying) x _ equal.symm
    intro k hk
    by_cases hv : k ∈ varying
    · right
      exact ⟨positive k hk hv, by simp [oneStep, hv], (member k hk).1 hv⟩
    · left
      exact ⟨by simp [oneStep, hv], (member k hk).2 hv⟩
  · intro constant
    apply constant
    intro k hk
    constructor
    · intro hv; simp [oneStep, hv]
    · intro hv; simp [oneStep, hv]

#print axioms same_zero_monotone
#print axioms positive_product_eq_factors
#print axioms cell_flatness
#print axioms one_step_iff_positive_cell_constant

end Paper11.StructuralCellFlatness
