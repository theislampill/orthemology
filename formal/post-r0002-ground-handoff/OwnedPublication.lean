import PartialGroundBridge
namespace Paper11.OwnedPublication
open Paper11.Guarded (lookup lookup_mem)
abbrev Ground := Paper11.PartialGroundBridge.Ground
abbrev World := Paper11.PartialGroundBridge.World
inductive Event where
  | acquire : Ground → Event
  | adopt : Ground → Event
  | publish : Ground → Event
structure State where
  archive : Paper11.PartialGroundBridge.State
  core : Paper11.PartialGroundBridge.State
  events : List Event := []
def initialise (legacy : Paper11.PartialGroundBridge.State) : State :=
  ⟨legacy, {receiver := legacy.receiver}, []⟩
-- The only fresh constructor calls the inherited executable, including its policy check.
def freshAcquire (w : World) (allow : Nat → Nat → Bool) (s : State)
    (e : Paper11.Footprint.Expr) (S : List Nat) : Option State := do
  let t ← Paper11.PartialGroundBridge.freshAcquire w allow s.core e S
  let g ← lookup t.acquired 0
  pure {s with core := t, events := .acquire g :: s.events}
def adopt (s : State) (i : Nat) : Option State := do
  let g ← lookup s.core.acquired i
  let t ← Paper11.PartialGroundBridge.adopt s.core i
  pure {s with core := t, events := .adopt g :: s.events}
def publish (s : State) (i : Nat) : Option State := do
  let g ← lookup s.core.owned i
  if g.epoch = s.core.receiver.core.epoch then
    pure {s with core := {s.core with reports := g :: s.core.reports}, events := .publish g :: s.events}
  else none
def advance (w : World) (s : State) (next : Nat) : Option State :=
  (Paper11.PartialGroundBridge.advance w s.core next).map (fun t => {s with core := t})
inductive Command where
  | fresh : Paper11.Footprint.Expr → List Nat → Command
  | adopt : Nat → Command
  | publish : Nat → Command
  | advance : Nat → Command
def execute (w : World) (allow : Nat → Nat → Bool) (s : State) : Command → Option State
  | .fresh e S => freshAcquire w allow s e S
  | .adopt i => adopt s i
  | .publish i => publish s i
  | .advance next => advance w s next
inductive WellFormed : List Event → Prop where
  | nil : WellFormed []
  | acquire {g es} : WellFormed es → WellFormed (.acquire g :: es)
  | adopt {g es} : WellFormed es → Event.acquire g ∈ es → WellFormed (.adopt g :: es)
  | publish {g es} : WellFormed es → Event.adopt g ∈ es → WellFormed (.publish g :: es)
structure Invariant (w : World) (s : State) : Prop where
  trueAcquired : ∀ g, g ∈ s.core.acquired → g.True w
  ownedAcquired : ∀ g, g ∈ s.core.owned → g ∈ s.core.acquired
  reportOwned : ∀ g, g ∈ s.core.reports → g ∈ s.core.owned
  acquireEvent : ∀ g, g ∈ s.core.acquired → Event.acquire g ∈ s.events
  adoptEvent : ∀ g, g ∈ s.core.owned → Event.adopt g ∈ s.events
  publishEvent : ∀ g, g ∈ s.core.reports → Event.publish g ∈ s.events
  ordered : WellFormed s.events

theorem initial_invariant (w : World) (legacy : Paper11.PartialGroundBridge.State) : Invariant w (initialise legacy) := by
  constructor <;> simp [initialise]
  exact WellFormed.nil

theorem fresh_local {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Paper11.Footprint.Expr} {S : List Nat} (h : freshAcquire w allow s e S = some t) :
    ∃ g u, Paper11.PartialGroundBridge.freshAcquire w allow s.core e S = some u ∧
      t = {s with core := u, events := .acquire g :: s.events} ∧
      g.True w ∧ g.epoch = s.core.receiver.core.epoch ∧
      (∀ k, k ∈ S → allow s.core.receiver.core.epoch k = true) ∧
      Paper11.Guarded.run (Paper11.PartialGroundBridge.observed w) s.core.receiver (S.reverse.map Paper11.Guarded.Command.read) = some u.receiver ∧
      u.receiver = Paper11.PartialGroundBridge.fresh w s.core.receiver S ∧ u.acquired = g :: s.core.acquired ∧
      u.owned = s.core.owned ∧ u.reports = s.core.reports := by
  cases hu : Paper11.PartialGroundBridge.freshAcquire w allow s.core e S with
  | none => simp [freshAcquire,hu] at h
  | some u =>
    obtain ⟨g,hg,he,hp,hr,hf,ha,ho,hrep⟩ := Paper11.PartialGroundBridge.freshAcquire_local hu
    simp [freshAcquire,hu,ha,lookup] at h
    subst t
    exact ⟨g,u,rfl,rfl,hg,he,hp,hr,hf,ha,ho,hrep⟩

theorem adopt_local {s t : State} {i : Nat} (h : adopt s i = some t) :
    ∃ g, lookup s.core.acquired i = some g ∧
      t = {s with core := {s.core with owned := g :: s.core.owned}, events := .adopt g :: s.events} := by
  cases hl : lookup s.core.acquired i with
  | none => simp [adopt,hl] at h
  | some g => simp [adopt,Paper11.PartialGroundBridge.adopt,hl] at h; exact ⟨g,rfl,h.symm⟩

theorem publish_shape {s t : State} {i : Nat} (h : publish s i = some t) :
    ∃ g, lookup s.core.owned i = some g ∧ g.epoch = s.core.receiver.core.epoch ∧
      t = {s with core := {s.core with reports := g :: s.core.reports}, events := .publish g :: s.events} := by
  cases hl : lookup s.core.owned i with
  | none => simp [publish,hl] at h
  | some g =>
    by_cases he : g.epoch = s.core.receiver.core.epoch
    · simp [publish,hl,he] at h; exact ⟨g,rfl,he,h.symm⟩
    · simp [publish,hl,he] at h

theorem fresh_invariant {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Paper11.Footprint.Expr} {S : List Nat}
    (hs : Invariant w s) (h : freshAcquire w allow s e S = some t) : Invariant w t := by
  obtain ⟨g,u,_,ht,hg,_,_,_,_,ha,ho,hr⟩ := fresh_local h
  subst t
  constructor
  · intro x hx
    rw [ha] at hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hg
    · exact hs.trueAcquired x hx
  · intro x hx
    rw [ho] at hx
    rw [ha]
    exact List.mem_cons_of_mem _ (hs.ownedAcquired x hx)
  · intro x hx
    rw [hr] at hx
    rw [ho]
    exact hs.reportOwned x hx
  · intro x hx
    rw [ha] at hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (hs.acquireEvent x hx)
  · intro x hx
    rw [ho] at hx
    exact List.mem_cons_of_mem _ (hs.adoptEvent x hx)
  · intro x hx
    rw [hr] at hx
    exact List.mem_cons_of_mem _ (hs.publishEvent x hx)
  · exact WellFormed.acquire hs.ordered

theorem adopt_invariant {w : World} {s t : State} {i : Nat}
    (hs : Invariant w s) (h : adopt s i = some t) : Invariant w t := by
  obtain ⟨g,hl,rfl⟩ := adopt_local h
  have hm := lookup_mem hl
  constructor
  · exact hs.trueAcquired
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hm
    · exact hs.ownedAcquired x hx
  · intro x hx
    exact List.mem_cons_of_mem _ (hs.reportOwned x hx)
  · intro x hx
    exact List.mem_cons_of_mem _ (hs.acquireEvent x hx)
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (hs.adoptEvent x hx)
  · intro x hx
    exact List.mem_cons_of_mem _ (hs.publishEvent x hx)
  · exact WellFormed.adopt hs.ordered (hs.acquireEvent g hm)

theorem publish_invariant {w : World} {s t : State} {i : Nat}
    (hs : Invariant w s) (h : publish s i = some t) : Invariant w t := by
  obtain ⟨g,hl,_,rfl⟩ := publish_shape h
  have hm := lookup_mem hl
  constructor
  · exact hs.trueAcquired
  · exact hs.ownedAcquired
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hm
    · exact hs.reportOwned x hx
  · intro x hx
    exact List.mem_cons_of_mem _ (hs.acquireEvent x hx)
  · intro x hx
    exact List.mem_cons_of_mem _ (hs.adoptEvent x hx)
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (hs.publishEvent x hx)
  · exact WellFormed.publish hs.ordered (hs.adoptEvent g hm)

theorem advance_invariant {w : World} {s t : State} {next : Nat}
    (hs : Invariant w s) (h : advance w s next = some t) : Invariant w t := by
  cases hu : Paper11.PartialGroundBridge.advance w s.core next with
  | none => simp [advance,hu] at h
  | some u =>
    simp [advance,hu] at h
    subst t
    obtain ⟨ha,ho,hr⟩ := Paper11.PartialGroundBridge.advance_preserves_history hu
    constructor
    · simpa only [ha] using hs.trueAcquired
    · simpa only [ha,ho] using hs.ownedAcquired
    · simpa only [ho,hr] using hs.reportOwned
    · simpa only [ha] using hs.acquireEvent
    · simpa only [ho] using hs.adoptEvent
    · simpa only [hr] using hs.publishEvent
    · exact hs.ordered

inductive Reachable (w : World) (allow : Nat → Nat → Bool) (legacy : Paper11.PartialGroundBridge.State) : State → Prop where
  | initial : Reachable w allow legacy (initialise legacy)
  | step {s t c} : Reachable w allow legacy s → execute w allow s c = some t → Reachable w allow legacy t

theorem reachable_invariant {w : World} {allow : Nat → Nat → Bool} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (h : Reachable w allow legacy s) : Invariant w s := by
  induction h with
  | initial => exact initial_invariant w legacy
  | @step s t c _ he ih =>
    cases c with
    | fresh e S => exact fresh_invariant ih he
    | adopt i => exact adopt_invariant ih he
    | publish i => exact publish_invariant ih he
    | advance n => exact advance_invariant ih he

theorem execute_archive {w : World} {allow : Nat → Nat → Bool} {s t : State} {c : Command}
    (h : execute w allow s c = some t) : t.archive = s.archive := by
  cases c with
  | fresh e S => obtain ⟨g,u,_,rfl,_⟩ := fresh_local h; rfl
  | adopt i => obtain ⟨g,_,rfl⟩ := adopt_local h; rfl
  | publish i => obtain ⟨g,_,_,rfl⟩ := publish_shape h; rfl
  | advance next =>
    change advance w s next = some t at h
    cases hu : Paper11.PartialGroundBridge.advance w s.core next with
    | none => simp [advance,hu] at h
    | some u => simp [advance,hu] at h; subst t; rfl

theorem immutable_archive {w : World} {allow : Nat → Nat → Bool} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (h : Reachable w allow legacy s) : s.archive = legacy := by
  induction h with
  | initial => rfl
  | step _ he ih => exact (execute_archive he).trans ih

theorem historical_report_truth {w : World} {allow : Nat → Nat → Bool} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (h : Reachable w allow legacy s) : ∀ g, g ∈ s.core.reports → g.True w := by
  have hs := reachable_invariant h
  intro g hg
  exact hs.trueAcquired g (hs.ownedAcquired g (hs.reportOwned g hg))

theorem publication_current_truth_provenance {w : World} {allow : Nat → Nat → Bool}
    {legacy : Paper11.PartialGroundBridge.State} {s t : State} {i : Nat}
    (hs : Reachable w allow legacy s) (h : publish s i = some t) :
    ∃ g, lookup s.core.owned i = some g ∧ Event.adopt g ∈ s.events ∧
      Event.acquire g ∈ s.events ∧ g.epoch = s.core.receiver.core.epoch ∧ g.True w ∧
      (Paper11.Footprint.evaluate g.expr (w s.core.receiver.core.epoch)).1 = g.value ∧
      t.core.reports = g :: s.core.reports ∧ t.events = Event.publish g :: s.events := by
  obtain ⟨g,hl,he,rfl⟩ := publish_shape h
  have hi := reachable_invariant hs
  have hm := lookup_mem hl
  have ha := hi.ownedAcquired g hm
  have ht := hi.trueAcquired g ha
  exact ⟨g,hl,hi.adoptEvent g hm,hi.acquireEvent g ha,he,ht,by simpa [he] using ht.2,rfl,rfl⟩

-- Constructive achievement from any core, hence any defective legacy receiver.
theorem fresh_owned_pipeline (w : World) (allow : Nat → Nat → Bool) (s : State)
    (e : Paper11.Footprint.Expr) (S : List Nat) (n : Nat)
    (hp : ∀ k, k ∈ S → allow s.core.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w s.core.receiver.core.epoch) = some n) :
    ∃ g t u v, freshAcquire w allow s e S = some t ∧ adopt t 0 = some u ∧
      publish u 0 = some v ∧ g.True w ∧ g.expr = e ∧ g.value = n ∧
      g.epoch = s.core.receiver.core.epoch ∧
      v.events = .publish g :: .adopt g :: .acquire g :: s.events ∧
      v.core.reports = g :: s.core.reports ∧ v.archive = s.archive := by
  obtain ⟨g,b,c,d,hb,hc,_,hg,hge,hgn,he,hba,hco,_,hbr⟩ :=
    Paper11.PartialGroundBridge.fresh_permitted_pipeline w allow s.core e S n hp hd
  obtain ⟨g',hg',he',_,_,_,hba',hbo,hbrep⟩ := Paper11.PartialGroundBridge.freshAcquire_local hb
  have hgg : g' = g := by rw [hba] at hba'; exact (List.cons.inj hba'.symm).1
  subst g'
  have hcshape : c = {b with owned := g :: b.owned} := by
    simpa [Paper11.PartialGroundBridge.adopt,hba,lookup] using hc.symm
  subst c
  let t : State := {s with core := b, events := .acquire g :: s.events}
  let u : State := {t with core := {b with owned := g :: b.owned}, events := .adopt g :: t.events}
  let v : State := {u with core := {u.core with reports := g :: u.core.reports}, events := .publish g :: u.events}
  refine ⟨g,t,u,v,?_,?_,?_,hg,hge,hgn,he,rfl,?_,rfl⟩
  · simp [freshAcquire,hb,hba,lookup,t]
  · simp [adopt,Paper11.PartialGroundBridge.adopt,t,u,hba,lookup]
  · have heb : g.epoch = b.receiver.core.epoch := by simpa [hbr,Paper11.PartialGroundBridge.fresh] using he
    simp [publish,u,t,lookup,heb,v]
  · exact congrArg (List.cons g) hbrep

-- A positive reachable witness, with no assumption at all on the legacy state.
theorem initialise_pipeline_reachable (w : World) (allow : Nat → Nat → Bool)
    (legacy : Paper11.PartialGroundBridge.State) (e : Paper11.Footprint.Expr) (S : List Nat) (n : Nat)
    (hp : ∀ k, k ∈ S → allow legacy.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w legacy.receiver.core.epoch) = some n) :
    ∃ g v, Reachable w allow legacy v ∧ g.True w ∧ g.expr = e ∧ g.value = n ∧
      v.core.reports = [g] ∧ v.events = [.publish g, .adopt g, .acquire g] ∧ v.archive = legacy := by
  obtain ⟨g,t,u,v,ht,hu,hv,hg,he,hn,_,hev,hr,ha⟩ :=
    fresh_owned_pipeline w allow (initialise legacy) e S n hp hd
  have rt : Reachable w allow legacy t := Reachable.step (c := .fresh e S) Reachable.initial ht
  have ru : Reachable w allow legacy u := Reachable.step (c := .adopt 0) rt hu
  have rv : Reachable w allow legacy v := Reachable.step (c := .publish 0) ru hv
  exact ⟨g,v,rv,hg,he,hn,hr,hev,ha⟩

theorem stale_owned_rejected (s : State) (i : Nat) (g : Ground)
    (hl : lookup s.core.owned i = some g) (he : g.epoch ≠ s.core.receiver.core.epoch) :
    publish s i = none := by simp [publish,hl,he]

theorem empty_owned_rejected (s : State) (i : Nat) (he : s.core.owned = []) :
    publish s i = none := by simp [publish,he,lookup]

#print axioms initialise_pipeline_reachable
#print axioms stale_owned_rejected
#print axioms empty_owned_rejected
#print axioms reachable_invariant
#print axioms immutable_archive
#print axioms fresh_local
#print axioms publication_current_truth_provenance
#print axioms historical_report_truth
#print axioms fresh_owned_pipeline
end Paper11.OwnedPublication
