import Std

namespace Paper11

inductive Expr where
  | numeral : Nat → Expr
  | add : Expr → Expr → Expr
  | mul : Expr → Expr → Expr
  deriving DecidableEq, Repr

def Expr.eval : Expr → Nat
  | .numeral n => n
  | .add a b => a.eval + b.eval
  | .mul a b => a.eval * b.eval

inductive Term where
  | refl : Expr → Term
  | numeralEq : Nat → Nat → Term
  | addEval : Nat → Nat → Nat → Term
  | mulEval : Nat → Nat → Nat → Term
  | symm : Term → Term
  | trans : Term → Term → Term
  | congrAdd : Term → Term → Term
  | congrMul : Term → Term → Term
  deriving Repr

abbrev Equation := Expr × Expr

def check : Term → Option Equation
  | .refl e => some (e,e)
  | .numeralEq n m => if n = m then some (.numeral n, .numeral m) else none
  | .addEval n m k => if n+m = k then some (.add (.numeral n) (.numeral m), .numeral k) else none
  | .mulEval n m k => if n*m = k then some (.mul (.numeral n) (.numeral m), .numeral k) else none
  | .symm p => do
      let (a,b) ← check p
      pure (b,a)
  | .trans p q => do
      let (a,b) ← check p
      let (c,d) ← check q
      if b = c then pure (a,d) else none
  | .congrAdd p q => do
      let (a,b) ← check p
      let (c,d) ← check q
      pure (.add a c, .add b d)
  | .congrMul p q => do
      let (a,b) ← check p
      let (c,d) ← check q
      pure (.mul a c, .mul b d)

def Equation.True (e : Equation) : Prop := e.1.eval = e.2.eval

theorem check_sound (t : Term) (e : Equation) (h : check t = some e) : e.True := by
  induction t generalizing e with
  | refl x =>
      simp only [check, Option.some.injEq] at h
      subst e
      rfl
  | numeralEq n m =>
      by_cases hn : n = m
      · simp [check, hn] at h
        subst e
        simp [Equation.True, Expr.eval]
      · simp [check, hn] at h
  | addEval n m k =>
      by_cases hn : n+m = k
      · simp [check, hn] at h
        subst e
        exact hn
      · simp [check, hn] at h
  | mulEval n m k =>
      by_cases hn : n*m = k
      · simp [check, hn] at h
        subst e
        exact hn
      · simp [check, hn] at h
  | symm p ih =>
      cases hp : check p with
      | none => simp [check, hp] at h
      | some pair =>
          rcases pair with ⟨a,b⟩
          have hab := ih (a,b) hp
          simp [check, hp] at h
          subst e
          exact hab.symm
  | trans p q ihp ihq =>
      cases hp : check p with
      | none => simp [check, hp] at h
      | some pair =>
          rcases pair with ⟨a,b⟩
          cases hq : check q with
          | none => simp [check, hp, hq] at h
          | some pair =>
              rcases pair with ⟨c,d⟩
              have hab := ihp (a,b) hp
              have hcd := ihq (c,d) hq
              by_cases hbc : b = c
              · simp [check, hp, hq, hbc] at h
                subst c
                subst e
                exact hab.trans hcd
              · simp [check, hp, hq, hbc] at h
  | congrAdd p q ihp ihq =>
      cases hp : check p with
      | none => simp [check, hp] at h
      | some pair =>
          rcases pair with ⟨a,b⟩
          cases hq : check q with
          | none => simp [check, hp, hq] at h
          | some pair =>
              rcases pair with ⟨c,d⟩
              have hab := ihp (a,b) hp
              have hcd := ihq (c,d) hq
              simp [check, hp, hq] at h
              subst e
              change a.eval = b.eval at hab
              change c.eval = d.eval at hcd
              change a.eval + c.eval = b.eval + d.eval
              rw [hab, hcd]
  | congrMul p q ihp ihq =>
      cases hp : check p with
      | none => simp [check, hp] at h
      | some pair =>
          rcases pair with ⟨a,b⟩
          cases hq : check q with
          | none => simp [check, hp, hq] at h
          | some pair =>
              rcases pair with ⟨c,d⟩
              have hab := ihp (a,b) hp
              have hcd := ihq (c,d) hq
              simp [check, hp, hq] at h
              subst e
              change a.eval = b.eval at hab
              change c.eval = d.eval at hcd
              change a.eval * c.eval = b.eval * d.eval
              rw [hab, hcd]

example : check (.mulEval 18 19 343) = none := by decide
example : check (.mulEval 18 19 342) = some (.mul (.numeral 18) (.numeral 19), .numeral 342) := by decide

def proveEval : Expr → Term
  | .numeral n => .refl (.numeral n)
  | .add a b => .trans (.congrAdd (proveEval a) (proveEval b)) (.addEval a.eval b.eval (a.eval+b.eval))
  | .mul a b => .trans (.congrMul (proveEval a) (proveEval b)) (.mulEval a.eval b.eval (a.eval*b.eval))

theorem proveEval_checks (e : Expr) : check (proveEval e) = some (e, .numeral e.eval) := by
  induction e with
  | numeral n => rfl
  | add a b ha hb => simp [proveEval, check, ha, hb, Expr.eval]
  | mul a b ha hb => simp [proveEval, check, ha, hb, Expr.eval]

structure Method where
  domain : List Expr
  run : Expr → Term

def Method.Valid (m : Method) : Prop :=
  ∀ e, e ∈ m.domain → ∃ n, check (m.run e) = some (e, .numeral n)

def evalMethod (domain : List Expr) : Method := ⟨domain, proveEval⟩

theorem evalMethod_valid (domain : List Expr) : (evalMethod domain).Valid := by
  intro e he
  exact ⟨e.eval, proveEval_checks e⟩

inductive Claim where
  | equality : Equation → Claim
  | cell : Nat → Nat → Claim
  deriving DecidableEq

def Claim.True (world : Nat → Option Nat) : Claim → Prop
  | .equality e => e.True
  | .cell key value => world key = some value

structure State where
  publicProofs : List Equation := []
  methods : List Method := []
  acquired : List Claim := []
  owned : List Claim := []

def State.Sound (world : Nat → Option Nat) (s : State) : Prop :=
  (∀ c, c ∈ s.acquired → c.True world) ∧
  (∀ c, c ∈ s.owned → c.True world)

inductive Step (world : Nat → Option Nat) : State → State → Prop where
  | publicCheck (s : State) (p : Term) (e : Equation) (h : check p = some e) :
      Step world s {s with publicProofs := e :: s.publicProofs}
  | install (s : State) (m : Method) (h : m.Valid) :
      Step world s {s with methods := m :: s.methods}
  | execute (s : State) (m : Method) (e : Expr) (n : Nat)
      (hm : m ∈ s.methods) (he : e ∈ m.domain)
      (hc : check (m.run e) = some (e, .numeral n)) :
      Step world s {s with acquired := .equality (e,.numeral n) :: s.acquired}
  | directRead (s : State) (key value : Nat) (h : world key = some value) :
      Step world s {s with acquired := .cell key value :: s.acquired}
  | retain (s : State) (c : Claim) (h : c ∈ s.acquired) :
      Step world s {s with acquired := c :: s.acquired}
  | adopt (s : State) (c : Claim) (h : c ∈ s.acquired) :
      Step world s {s with owned := c :: s.owned}

theorem step_sound {world : Nat → Option Nat} {s t : State}
    (hs : s.Sound world) (h : Step world s t) : t.Sound world := by
  rcases hs with ⟨ha,ho⟩
  cases h with
  | publicCheck p e hc => exact ⟨ha,ho⟩
  | install m hm => exact ⟨ha,ho⟩
  | execute m e n hm he hc =>
      constructor
      · intro c hmem
        simp only [List.mem_cons] at hmem
        rcases hmem with heq | hold
        · subst c
          exact check_sound (m.run e) (e,.numeral n) hc
        · exact ha c hold
      · exact ho
  | directRead key value hv =>
      constructor
      · intro c hmem
        simp only [List.mem_cons] at hmem
        rcases hmem with heq | hold
        · subst c
          exact hv
        · exact ha c hold
      · exact ho
  | retain c hc =>
      constructor
      · intro d hmem
        simp only [List.mem_cons] at hmem
        rcases hmem with heq | hold
        · subst d
          exact ha c hc
        · exact ha d hold
      · exact ho
  | adopt c hc =>
      constructor
      · exact ha
      · intro d hmem
        simp only [List.mem_cons] at hmem
        rcases hmem with heq | hold
        · subst d
          exact ha c hc
        · exact ho d hold

inductive Run (world : Nat → Option Nat) : State → State → Prop where
  | refl (s : State) : Run world s s
  | next {s t u : State} : Run world s t → Step world t u → Run world s u

theorem run_sound {world : Nat → Option Nat} {s t : State}
    (hs : s.Sound world) (hr : Run world s t) : t.Sound world := by
  induction hr with
  | refl => exact hs
  | next hrun hstep ih => exact step_sound ih hstep

theorem empty_sound (world : Nat → Option Nat) : ({} : State).Sound world := by
  constructor <;> intro c hc <;> simp at hc

theorem owned_assertion_true {world : Nat → Option Nat} {s : State}
    (hr : Run world {} s) (c : Claim) (hc : c ∈ s.owned) : c.True world :=
  (run_sound (empty_sound world) hr).2 c hc

theorem installed_method_can_be_used {world : Nat → Option Nat} (s : State) (m : Method)
    (hm : m ∈ s.methods) (hv : m.Valid) (e : Expr) (he : e ∈ m.domain) :
    ∃ n t, Run world s t ∧ .equality (e,.numeral n) ∈ t.owned := by
  obtain ⟨n, hn⟩ := hv e he
  let t : State := {s with acquired := .equality (e,.numeral n) :: s.acquired}
  let u : State := {t with owned := .equality (e,.numeral n) :: t.owned}
  refine ⟨n,u,?_,?_⟩
  · exact .next (.next (.refl s) (.execute s m e n hm he hn))
      (.adopt t (.equality (e,.numeral n)) (by simp [t]))
  · simp [u]

-- Public revalidation and installation do not manufacture an owned assertion.
inductive Passive (world : Nat → Option Nat) : State → State → Prop where
  | publicCheck (s : State) (p : Term) (e : Equation) (h : check p = some e) :
      Passive world s {s with publicProofs := e :: s.publicProofs}
  | install (s : State) (m : Method) (h : m.Valid) :
      Passive world s {s with methods := m :: s.methods}

theorem passive_owned_unchanged {world : Nat → Option Nat} {s t : State}
    (h : Passive world s t) : t.owned = s.owned := by cases h <;> rfl

inductive PassiveRun (world : Nat → Option Nat) : State → State → Prop where
  | refl (s : State) : PassiveRun world s s
  | next {s t u : State} : PassiveRun world s t → Passive world t u → PassiveRun world s u

theorem passive_run_owned_unchanged {world : Nat → Option Nat} {s t : State}
    (h : PassiveRun world s t) : t.owned = s.owned := by
  induction h with
  | refl => rfl
  | next hrun hstep ih => exact (passive_owned_unchanged hstep).trans ih

def Public (s : State) (e : Expr) : Prop := (e,.numeral e.eval) ∈ s.publicProofs

def Capable (s : State) (e : Expr) : Prop :=
  ∃ m, m ∈ s.methods ∧ m.Valid ∧ e ∈ m.domain

def Owned (s : State) (e : Expr) : Prop := .equality (e,.numeral e.eval) ∈ s.owned

theorem public_and_capable_without_ownership (world : Nat → Option Nat) (e : Expr) :
    ∃ s, Run world {} s ∧ Public s e ∧ Capable s e ∧ ¬ Owned s e := by
  let a : State := {publicProofs := [(e,.numeral e.eval)]}
  let m := evalMethod [e]
  let b : State := {a with methods := [m]}
  refine ⟨b,?_,?_,?_,?_⟩
  · exact .next (.next (.refl {}) (.publicCheck {} (proveEval e) (e,.numeral e.eval) (proveEval_checks e)))
      (.install a m (evalMethod_valid [e]))
  · simp [Public,b,a]
  · refine ⟨m,?_,evalMethod_valid [e],?_⟩
    · simp [b]
    · simp [m,evalMethod]
  · simp [Owned,b,a]

#print axioms check_sound
#print axioms owned_assertion_true
#print axioms installed_method_can_be_used
#print axioms passive_run_owned_unchanged
#print axioms public_and_capable_without_ownership

end Paper11
