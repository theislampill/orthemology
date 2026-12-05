namespace Paper11.Footprint

abbrev World := Nat → Nat

inductive Expr where
  | lit : Nat → Expr
  | read : Nat → Expr
  | add : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  | ifZero : Expr → Expr → Expr → Expr
  deriving DecidableEq, Repr

-- The trace includes the condition and only the branch actually evaluated.
def evaluate : Expr → World → Nat × List Nat
  | .lit n, _ => (n, [])
  | .read k, w => (w k, [k])
  | .add a b, w => ((evaluate a w).1 + (evaluate b w).1,
                    (evaluate a w).2 ++ (evaluate b w).2)
  | .mul a b, w => ((evaluate a w).1 * (evaluate b w).1,
                    (evaluate a w).2 ++ (evaluate b w).2)
  | .ifZero c a b, w =>
      if (evaluate c w).1 = 0 then
        ((evaluate a w).1, (evaluate c w).2 ++ (evaluate a w).2)
      else ((evaluate b w).1, (evaluate c w).2 ++ (evaluate b w).2)

def AgreeOn (keys : List Nat) (w v : World) : Prop :=
  ∀ k, k ∈ keys → w k = v k

-- Complete actual read footprints transport both result and branch trace.
theorem evaluate_frame (e : Expr) (w v : World)
    (h : AgreeOn (evaluate e w).2 w v) : evaluate e v = evaluate e w := by
  induction e with
  | lit n => rfl
  | read k =>
      have hk := h k (by simp [evaluate])
      simp [evaluate, hk]
  | add a b ia ib =>
      have ha : AgreeOn (evaluate a w).2 w v := by
        intro k hk
        exact h k (by simp [evaluate, hk])
      have hb : AgreeOn (evaluate b w).2 w v := by
        intro k hk
        exact h k (by simp [evaluate, hk])
      simp [evaluate, ia ha, ib hb]
  | mul a b ia ib =>
      have ha : AgreeOn (evaluate a w).2 w v := by
        intro k hk
        exact h k (by simp [evaluate, hk])
      have hb : AgreeOn (evaluate b w).2 w v := by
        intro k hk
        exact h k (by simp [evaluate, hk])
      simp [evaluate, ia ha, ib hb]
  | ifZero c a b ic ia ib =>
      by_cases hc : (evaluate c w).1 = 0
      · have hcond : AgreeOn (evaluate c w).2 w v := by
          intro k hk
          exact h k (by simp [evaluate, hc, hk])
        have ha : AgreeOn (evaluate a w).2 w v := by
          intro k hk
          exact h k (by simp [evaluate, hc, hk])
        simp [evaluate, ic hcond, hc, ia ha]
      · have hcond : AgreeOn (evaluate c w).2 w v := by
          intro k hk
          exact h k (by simp [evaluate, hc, hk])
        have hb : AgreeOn (evaluate b w).2 w v := by
          intro k hk
          exact h k (by simp [evaluate, hc, hk])
        simp [evaluate, ic hcond, hc, ib hb]

-- A trusted change cover is a premise about the actual source transition.
def ChangeCover (changed : List Nat) (w v : World) : Prop :=
  ∀ k, ¬ k ∈ changed → w k = v k

def Disjoint (a b : List Nat) : Prop := ∀ k, k ∈ a → ¬ k ∈ b

theorem frame_from_change_cover (e : Expr) (w v : World) (changed : List Nat)
    (hc : ChangeCover changed w v)
    (hd : Disjoint (evaluate e w).2 changed) :
    evaluate e v = evaluate e w := by
  apply evaluate_frame
  intro k hk
  exact hc k (hd k hk)

-- Extensional reference check; this helper DOES reevaluate the old expression.
-- The receipt-based operation below avoids that implementation cost.
def reuse (e : Expr) (old : World) (changed : List Nat) : Option Nat :=
  if ((evaluate e old).2.any (fun k => changed.contains k)) then none
  else some (evaluate e old).1

theorem reuse_sound (e : Expr) (old current : World) (changed : List Nat) (n : Nat)
    (hc : ChangeCover changed old current)
    (hr : reuse e old changed = some n) : (evaluate e current).1 = n := by
  unfold reuse at hr
  split at hr
  · contradiction
  · rename_i hn
    have hd : Disjoint (evaluate e old).2 changed := by
      intro k hk hkc
      have hex : (evaluate e old).2.any (fun k => changed.contains k) = true := by
        exact List.any_eq_true.mpr ⟨k, hk, by simp [hkc]⟩
      simp [hex] at hn
      exact hn k hk hkc
    have he := frame_from_change_cover e old current changed hc hd
    simp only [Option.some.injEq] at hr
    rw [he]
    exact hr

structure Receipt where
  expression : Expr
  value : Nat
  reads : List Nat
  deriving DecidableEq, Repr

def capture (e : Expr) (w : World) : Receipt :=
  let result := evaluate e w
  ⟨e, result.1, result.2⟩

def Receipt.SoundAt (r : Receipt) (w : World) : Prop :=
  evaluate r.expression w = (r.value, r.reads)

theorem capture_sound (e : Expr) (w : World) : (capture e w).SoundAt w := by
  simp [capture, Receipt.SoundAt]

-- This actual operation examines only the stored trace and change list.
def publish (r : Receipt) (changed : List Nat) : Option Nat :=
  if r.reads.any (fun k => changed.contains k) then none else some r.value

theorem publish_sound (r : Receipt) (old current : World) (changed : List Nat) (n : Nat)
    (hs : r.SoundAt old) (hc : ChangeCover changed old current)
    (hp : publish r changed = some n) : (evaluate r.expression current).1 = n := by
  unfold publish at hp
  split at hp
  · contradiction
  · rename_i hn
    have hd : Disjoint (evaluate r.expression old).2 changed := by
      intro k hk hkc
      have he : (evaluate r.expression old).2 = r.reads := congrArg Prod.snd hs
      rw [he] at hk
      have hex : r.reads.any (fun k => changed.contains k) = true := by
        exact List.any_eq_true.mpr ⟨k,hk,by simp [hkc]⟩
      simp [hex] at hn
      exact hn k hk hkc
    have hf := frame_from_change_cover r.expression old current changed hc hd
    rw [hf, hs]
    exact Option.some.inj hp

-- A branch example: changes to an unexecuted branch need not invalidate.
def w0 : World := fun k => if k = 0 then 0 else if k = 1 then 7 else 9
def wOther : World := fun k => if k = 2 then 99 else w0 k
def branch : Expr := .ifZero (.read 0) (.read 1) (.read 2)
example : ChangeCover [2] w0 wOther := by
  intro k hk
  have hne : k ≠ 2 := by simpa using hk
  simp [wOther, hne]
example : evaluate branch w0 = (7,[0,1]) := by rfl
example : evaluate branch wOther = (7,[0,1]) := by rfl
example : reuse branch w0 [2] = some 7 := by rfl

-- Omitting the control dependency would unsoundly preserve the old answer.
def wGuard : World := fun k => if k = 0 then 1 else if k = 1 then 7 else 9
example : evaluate branch wGuard = (9,[0,2]) := by rfl
example : reuse branch w0 [0] = none := by rfl

-- Complete dynamic support is sufficient, but need not be minimal semantic support.
example (w : World) : (evaluate (.mul (.lit 0) (.read 9)) w).1 = 0 := by
  simp [evaluate]
example : reuse (.mul (.lit 0) (.read 9)) w0 [9] = none := by rfl

example : publish (capture branch w0) [2] = some 7 := by rfl
example : publish (capture branch w0) [0] = none := by rfl
-- A false/incomplete change cover is NOT made true by this checker.
example : publish (capture branch w0) [] = some 7 := by rfl
example : (evaluate branch wGuard).1 ≠ 7 := by decide

-- Equal answers do not identify the operative branch or its acquired trace.
def equalAnswerOld : World := fun k => if k = 0 then 0 else 7
def equalAnswerNew : World := fun k => if k = 0 then 1 else 7
example : (evaluate branch equalAnswerOld).1 = (evaluate branch equalAnswerNew).1 := by rfl
example : (evaluate branch equalAnswerOld).2 ≠ (evaluate branch equalAnswerNew).2 := by decide
example : ¬ (capture branch equalAnswerOld).SoundAt equalAnswerNew := by
  simp [capture, Receipt.SoundAt, evaluate, branch, equalAnswerOld, equalAnswerNew]
example : publish (capture branch equalAnswerOld) [0] = none := by rfl
-- Fresh capture has a different route; its validity need not erase the old receipt.
example : (capture branch equalAnswerNew).SoundAt equalAnswerNew := capture_sound _ _
example : publish (capture branch equalAnswerNew) [] = some 7 := by rfl

#print axioms publish_sound
#print axioms evaluate_frame
#print axioms frame_from_change_cover
#print axioms reuse_sound
end Paper11.Footprint
