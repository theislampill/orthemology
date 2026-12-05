import formal.footprint.FootprintReceiver
import Std

namespace Paper11.CornerValueSupport
open Paper11.Footprint

def readKeys : Expr → List Nat
  | .lit _ => []
  | .read k => [k]
  | .add a b | .mul a b => readKeys a ++ readKeys b
  | .ifZero c a b => readKeys c ++ readKeys a ++ readKeys b

def SameZero (keys : List Nat) (u v : World) : Prop :=
  ∀ k, k ∈ keys → (u k = 0 ↔ v k = 0)

theorem sameZero_mono {xs ys : List Nat} {u v : World}
    (h : SameZero ys u v) (sub : ∀ k, k ∈ xs → k ∈ ys) : SameZero xs u v :=
  fun k hk => h k (sub k hk)

theorem zero_pattern (e : Expr) (u v : World) (h : SameZero (readKeys e) u v) :
    (evaluate e u).1 = 0 ↔ (evaluate e v).1 = 0 := by
  induction e with
  | lit n => rfl
  | read k => exact h k (by simp [readKeys])
  | add a b ia ib =>
    have ha := ia (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    have hb := ib (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    simp only [evaluate]
    omega
  | mul a b ia ib =>
    have ha := ia (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    have hb := ib (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    simpa only [evaluate, Nat.mul_eq_zero] using or_congr ha hb
  | ifZero c a b ic ia ib =>
    have hc := ic (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    have ha := ia (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    have hb := ib (sameZero_mono h (by intro k hk; simp [readKeys, hk]))
    by_cases hz : (evaluate c u).1 = 0
    · simp [evaluate, hz, hc.mp hz, ha]
    · have hv : (evaluate c v).1 ≠ 0 := fun z => hz (hc.mpr z)
      simp [evaluate, hz, hv, hb]

-- Free reads in u are either zero or at least the positive threshold.
def LargeFree (keys S : List Nat) (u : World) (M : Nat) : Prop :=
  ∀ k, k ∈ keys → k ∉ S → u k = 0 ∨ M ≤ u k

theorem small_value_transport (e : Expr) (S : List Nat) (u v : World) (M : Nat)
    (_hM : 0 < M) (agree : AgreeOn S u v)
    (pattern : SameZero (readKeys e) u v)
    (large : LargeFree (readKeys e) S u M)
    (small : (evaluate e u).1 < M) :
    (evaluate e v).1 = (evaluate e u).1 := by
  induction e with
  | lit n => rfl
  | read k =>
    by_cases hs : k ∈ S
    · exact (agree k hs).symm
    · have hl := large k (by simp [readKeys]) hs
      rcases hl with hz | hl
      · exact (pattern k (by simp [readKeys])).mp hz |>.trans hz.symm
      · simp only [evaluate] at small
        omega
  | add a b ia ib =>
    have pa : SameZero (readKeys a) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pb : SameZero (readKeys b) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have la : LargeFree (readKeys a) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    have lb : LargeFree (readKeys b) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    have sa : (evaluate a u).1 < M := by simp only [evaluate] at small; omega
    have sb : (evaluate b u).1 < M := by simp only [evaluate] at small; omega
    simp only [evaluate, ia pa la sa, ib pb lb sb]
  | mul a b ia ib =>
    have pa : SameZero (readKeys a) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pb : SameZero (readKeys b) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have la : LargeFree (readKeys a) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    have lb : LargeFree (readKeys b) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    by_cases za : (evaluate a u).1 = 0
    · simp [evaluate, za, (zero_pattern a u v pa).mp za]
    by_cases zb : (evaluate b u).1 = 0
    · simp [evaluate, zb, (zero_pattern b u v pb).mp zb]
    have posa : 0 < (evaluate a u).1 := Nat.pos_of_ne_zero za
    have posb : 0 < (evaluate b u).1 := Nat.pos_of_ne_zero zb
    have sa : (evaluate a u).1 < M := Nat.lt_of_le_of_lt (Nat.le_mul_of_pos_right _ posb) small
    have sb : (evaluate b u).1 < M := Nat.lt_of_le_of_lt (Nat.le_mul_of_pos_left _ posa) small
    simp only [evaluate, ia pa la sa, ib pb lb sb]
  | ifZero c a b ic ia ib =>
    have pc : SameZero (readKeys c) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pa : SameZero (readKeys a) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have pb : SameZero (readKeys b) u v := sameZero_mono pattern (by intro k hk; simp [readKeys, hk])
    have la : LargeFree (readKeys a) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    have lb : LargeFree (readKeys b) S u M := by intro k hk; exact large k (by simp [readKeys, hk])
    have hc := zero_pattern c u v pc
    by_cases hz : (evaluate c u).1 = 0
    · have sa : (evaluate a u).1 < M := by simpa [evaluate, hz] using small
      simpa [evaluate, hz, hc.mp hz] using ia pa la sa
    · have hv : (evaluate c v).1 ≠ 0 := fun z => hz (hc.mpr z)
      have sb : (evaluate b u).1 < M := by simpa [evaluate, hz] using small
      simpa [evaluate, hz, hv] using ib pb lb sb

-- Enumerate the powerset as a list; no oracle or polynomial compiler is used.
def masks : List Nat → List (List Nat)
  | [] => [[]]
  | k :: ks => masks ks ++ (masks ks).map (k :: ·)

theorem masks_length (ks : List Nat) : (masks ks).length = 2 ^ ks.length := by
  induction ks with
  | nil => simp [masks]
  | cons k ks ih => simp [masks, ih, Nat.pow_succ, Nat.mul_two]

theorem filter_mem_masks (ks : List Nat) (p : Nat → Bool) :
    ks.filter p ∈ masks ks := by
  induction ks with
  | nil => simp [masks]
  | cons k ks ih =>
    by_cases hp : p k = true
    · simp [List.filter_cons, hp, masks, ih]
    · simp [List.filter_cons, hp, masks, ih]

def uniqueKeys : List Nat → List Nat
  | [] => []
  | k :: ks => (uniqueKeys ks).insert k

theorem mem_uniqueKeys (ks : List Nat) (k : Nat) :
    k ∈ uniqueKeys ks ↔ k ∈ ks := by
  induction ks with
  | nil => simp [uniqueKeys]
  | cons j js ih => simp [uniqueKeys, ih]

theorem uniqueKeys_nodup (ks : List Nat) : (uniqueKeys ks).Nodup := by
  induction ks with
  | nil => simp [uniqueKeys]
  | cons k ks ih =>
    by_cases hk : k ∈ uniqueKeys ks
    · simpa [uniqueKeys, List.insert, hk] using ih
    · simpa [uniqueKeys, List.insert, hk, List.nodup_cons] using ih

def freeKeys (e : Expr) (S : List Nat) : List Nat :=
  (uniqueKeys (readKeys e)).filter (fun k => !S.contains k)

theorem freeKeys_nodup (e : Expr) (S : List Nat) : (freeKeys e S).Nodup :=
  List.Nodup.sublist List.filter_sublist (uniqueKeys_nodup _)

theorem mem_freeKeys (e : Expr) (S : List Nat) (k : Nat) :
    k ∈ freeKeys e S ↔ k ∈ readKeys e ∧ k ∉ S := by
  simp [freeKeys, mem_uniqueKeys]

def cornerWorld (w : World) (S : List Nat) (M : Nat) (mask : List Nat) : World :=
  fun k => if k ∈ S then w k else if k ∈ mask then M else 0

def ValueSupport (e : Expr) (w : World) (S : List Nat) : Prop :=
  ∀ v, AgreeOn S w v → (evaluate e v).1 = (evaluate e w).1

def cornerCheck (e : Expr) (w : World) (S : List Nat) : Bool :=
  let n := (evaluate e w).1
  (masks (freeKeys e S)).all (fun mask =>
    (evaluate e (cornerWorld w S (n + 1) mask)).1 == n)

theorem cornerCheck_complete (e : Expr) (w : World) (S : List Nat)
    (hs : ValueSupport e w S) : cornerCheck e w S = true := by
  apply List.all_eq_true.mpr
  intro mask hm
  apply beq_iff_eq.mpr
  apply hs
  intro k hk
  simp [cornerWorld, hk]

theorem cornerCheck_sound (e : Expr) (w : World) (S : List Nat)
    (hc : cornerCheck e w S = true) : ValueSupport e w S := by
  intro v hv
  let n := (evaluate e w).1
  let mask := (freeKeys e S).filter (fun k => v k != 0)
  let u := cornerWorld w S (n + 1) mask
  have hm : mask ∈ masks (freeKeys e S) := filter_mem_masks _ _
  have hu : (evaluate e u).1 = n := by
    exact beq_iff_eq.mp (List.all_eq_true.mp hc mask hm)
  have agree : AgreeOn S u v := by
    intro k hk
    simpa [u, cornerWorld, hk] using hv k hk
  have pattern : SameZero (readKeys e) u v := by
    intro k hk
    by_cases hs : k ∈ S
    · simp only [u, cornerWorld, if_pos hs]
      exact (congrArg (· = 0) (hv k hs)).to_iff
    · have hf : k ∈ freeKeys e S := (mem_freeKeys e S k).mpr ⟨hk, hs⟩
      by_cases hz : v k = 0
      · simp [u, cornerWorld, hs, mask, hz]
      · simp [u, cornerWorld, hs, mask, hf, hz]
  have large : LargeFree (readKeys e) S u (n + 1) := by
    intro k hk hs
    by_cases hm : k ∈ mask <;> simp [u, cornerWorld, hs, hm]
  have small : (evaluate e u).1 < n + 1 := by omega
  have transport := small_value_transport e S u v (n + 1) (by omega) agree pattern large small
  exact transport.trans hu

theorem cornerCheck_iff_valueSupport (e : Expr) (w : World) (S : List Nat) :
    cornerCheck e w S = true ↔ ValueSupport e w S :=
  ⟨cornerCheck_sound e w S, cornerCheck_complete e w S⟩

-- Partial-input receiving interface. Outside S, the reference uses synthetic zero.
def partialReference (S : List Nat) (vals : World) : World :=
  fun k => if k ∈ S then vals k else 0

def Matches (S : List Nat) (vals v : World) : Prop :=
  ∀ k, k ∈ S → v k = vals k

def partialDecode (e : Expr) (S : List Nat) (vals : World) : Option Nat :=
  let ref := partialReference S vals
  if cornerCheck e ref S then some (evaluate e ref).1 else none

theorem partialDecode_congr (e : Expr) (S : List Nat) (vals vals' : World)
    (h : AgreeOn S vals vals') : partialDecode e S vals = partialDecode e S vals' := by
  have he : partialReference S vals = partialReference S vals' := by
    funext k
    by_cases hk : k ∈ S
    · simp [partialReference, hk, h k hk]
    · simp [partialReference, hk]
  simp only [partialDecode, he]

theorem partialDecode_sound (e : Expr) (S : List Nat) (vals : World) (n : Nat)
    (hd : partialDecode e S vals = some n) :
    ∀ v, Matches S vals v → (evaluate e v).1 = n := by
  dsimp only [partialDecode] at hd
  split at hd
  · rename_i hc
    have hn : (evaluate e (partialReference S vals)).1 = n := Option.some.inj hd
    intro v hv
    have ha : AgreeOn S (partialReference S vals) v := by
      intro k hk
      simpa [partialReference, hk] using (hv k hk).symm
    exact (cornerCheck_sound e (partialReference S vals) S hc v ha).trans hn
  · contradiction

theorem partialDecode_complete (e : Expr) (S : List Nat) (vals : World) (c : Nat)
    (hc : ∀ v, Matches S vals v → (evaluate e v).1 = c) :
    partialDecode e S vals = some c := by
  have hr : Matches S vals (partialReference S vals) := by
    intro k hk
    simp [partialReference, hk]
  have hn := hc (partialReference S vals) hr
  have hs : ValueSupport e (partialReference S vals) S := by
    intro v hv
    have hm : Matches S vals v := by
      intro k hk
      have hh := hv k hk
      simpa [partialReference, hk] using hh.symm
    exact (hc v hm).trans hn.symm
  simp [partialDecode, cornerCheck_complete e (partialReference S vals) S hs, hn]

theorem partialDecode_iff (e : Expr) (S : List Nat) (vals : World) (c : Nat) :
    partialDecode e S vals = some c ↔
    ∀ v, Matches S vals v → (evaluate e v).1 = c :=
  ⟨partialDecode_sound e S vals c, partialDecode_complete e S vals c⟩

-- Neither branch choice nor an actual guard value is required by this input.
example : partialDecode branch [1, 2] (fun _ => 7) = some 7 := by decide

-- Kernel-reduced checks: value support can discard an actually read key.
example (w : World) : cornerCheck (.mul (.lit 0) (.read 9)) w [] = true := by
  apply cornerCheck_complete
  intro v hv
  simp [evaluate]

-- The guard is needed for this unequal-answer branch.
example : cornerCheck branch w0 [0, 1] = true := by decide
example : cornerCheck branch w0 [1] = false := by decide

-- A fixed 0/1 test would miss the value 2; the target-adaptive check rejects.
def adaptiveExample : Expr := .ifZero (.read 0) (.lit 1) (.read 0)
example : cornerCheck adaptiveExample (fun _ => 0) [] = false := by decide

#print axioms partialDecode_congr
#print axioms partialDecode_sound
#print axioms partialDecode_complete
#print axioms partialDecode_iff
#print axioms masks_length
#print axioms freeKeys_nodup
#print axioms zero_pattern
#print axioms small_value_transport
#print axioms cornerCheck_sound
#print axioms cornerCheck_complete
#print axioms cornerCheck_iff_valueSupport
end Paper11.CornerValueSupport
