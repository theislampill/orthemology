import CachedGround
import OwnedPublication

namespace Paper11.JoinedCachedPublication
open Paper11.Guarded (lookup)
abbrev World := Paper11.PartialGroundBridge.World
abbrev Ground := Paper11.PartialGroundBridge.Ground
abbrev Expr := Paper11.Footprint.Expr
structure State where
  publication : Paper11.OwnedPublication.State
  cache : Paper11.CachedGround.Cache

def initialise (legacy : Paper11.PartialGroundBridge.State) : State :=
  ⟨Paper11.OwnedPublication.initialise legacy, Paper11.CachedGround.init legacy.receiver⟩
structure Invariant (w : World) (s : State) : Prop where
  receiverEq : s.cache.receiver = s.publication.core.receiver
  cacheSound : Paper11.CachedGround.Invariant w s.cache
  publicationSound : Paper11.OwnedPublication.Invariant w s.publication

def install (s : State) (d : Paper11.CachedGround.Cache) (out : Option Ground) : State :=
  ⟨match out with
   | none => {s.publication with core := {s.publication.core with receiver := d.receiver}}
   | some g => {s.publication with
       core := {s.publication.core with receiver := d.receiver, acquired := g :: s.publication.core.acquired},
       events := .acquire g :: s.publication.events}, d⟩
def acquire (w : World) (allow : Nat → Nat → Bool) (s : State)
    (e : Expr) (S : List Nat) : Option State :=
  (Paper11.CachedGround.acquire w allow s.cache e S).map (fun result => install s result.1 result.2)
def adopt (s : State) (i : Nat) : Option State :=
  (Paper11.OwnedPublication.adopt s.publication i).map (fun p => ⟨p,s.cache⟩)
def publish (s : State) (i : Nat) : Option State :=
  (Paper11.OwnedPublication.publish s.publication i).map (fun p => ⟨p,s.cache⟩)
def advance (w : World) (s : State) (next : Nat) : Option State := do
  let p ← Paper11.OwnedPublication.advance w s.publication next
  let c ← Paper11.CachedGround.advance w s.cache next
  pure ⟨p,c⟩

theorem initial_invariant (w : World) (legacy : Paper11.PartialGroundBridge.State) : Invariant w (initialise legacy) :=
  ⟨rfl,Paper11.CachedGround.init_invariant _ _,Paper11.OwnedPublication.initial_invariant _ _⟩

theorem install_invariant {w : World} {s : State} {d : Paper11.CachedGround.Cache} {out : Option Ground}
    (hs : Invariant w s) (hc : Paper11.CachedGround.Invariant w d)
    (hg : ∀ g, out = some g → g.True w) : Invariant w (install s d out) := by
  refine ⟨?_,hc,?_⟩
  · cases out <;> rfl
  · cases out with
    | none =>
      have hi := hs.publicationSound
      exact ⟨hi.trueAcquired,hi.ownedAcquired,hi.reportOwned,hi.acquireEvent,hi.adoptEvent,hi.publishEvent,hi.ordered⟩
    | some g =>
      have hi := hs.publicationSound
      constructor
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hg x rfl
        · exact hi.trueAcquired x hx
      · intro x hx; exact List.mem_cons_of_mem _ (hi.ownedAcquired x hx)
      · exact hi.reportOwned
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact List.mem_cons_self
        · exact List.mem_cons_of_mem _ (hi.acquireEvent x hx)
      · intro x hx; exact List.mem_cons_of_mem _ (hi.adoptEvent x hx)
      · intro x hx; exact List.mem_cons_of_mem _ (hi.publishEvent x hx)
      · exact Paper11.OwnedPublication.WellFormed.acquire hi.ordered

theorem acquire_local {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Expr} {S : List Nat} (h : acquire w allow s e S = some t) :
    ∃ d out, Paper11.CachedGround.acquire w allow s.cache e S = some (d,out) ∧
      t = install s d out ∧ Paper11.CachedGround.fill w allow s.cache S = some d ∧
      Paper11.PartialGroundBridge.derive d.receiver e S = out := by
  cases ha : Paper11.CachedGround.acquire w allow s.cache e S with
  | none => simp [acquire,ha] at h
  | some result =>
    obtain ⟨d,out⟩ := result
    simp [acquire,ha] at h
    exact ⟨d,out,rfl,h.symm,Paper11.CachedGround.acquire_retains_fill ha⟩

theorem acquire_invariant {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Expr} {S : List Nat} (hs : Invariant w s)
    (h : acquire w allow s e S = some t) : Invariant w t := by
  obtain ⟨d,out,ha,rfl,hf,_⟩ := acquire_local h
  apply install_invariant hs (Paper11.CachedGround.fill_invariant hs.cacheSound hf)
  intro g hg
  rw [hg] at ha
  exact (Paper11.CachedGround.acquire_sound hs.cacheSound ha).2.1

theorem acquire_actual_reads {w : World} {allow : Nat → Nat → Bool} {s t : State}
    {e : Expr} {S : List Nat} (hs : Invariant w s)
    (h : acquire w allow s e S = some t) :
    (∀ k, k ∈ Paper11.CachedGround.missing s.cache S → allow s.cache.receiver.core.epoch k = true) ∧
    Paper11.Guarded.run (Paper11.PartialGroundBridge.observed w) s.publication.core.receiver
      ((Paper11.CachedGround.missing s.cache S).reverse.map Paper11.Guarded.Command.read) =
      some t.publication.core.receiver ∧
    ((Paper11.CachedGround.missing s.cache S).reverse.map Paper11.Guarded.Command.read).length =
      (Paper11.CachedGround.missing s.cache S).length := by
  obtain ⟨d,out,_,rfl,hf,_⟩ := acquire_local h
  obtain ⟨hp,hr⟩ := Paper11.CachedGround.fill_actual_run hf
  refine ⟨hp,?_,Paper11.CachedGround.read_count _ _⟩
  rw [← hs.receiverEq]
  cases out <;> exact hr

theorem failed_decoder_retains_fill {w : World} {allow : Nat → Nat → Bool}
    {s : State} {d : Paper11.CachedGround.Cache} {e : Expr} {S : List Nat}
    (hf : Paper11.CachedGround.fill w allow s.cache S = some d) (hd : Paper11.PartialGroundBridge.derive d.receiver e S = none) :
    acquire w allow s e S = some (install s d none) ∧
    (install s d none).cache = d ∧
    (install s d none).publication.core.receiver = d.receiver ∧
    (install s d none).publication.core.acquired = s.publication.core.acquired ∧
    (install s d none).publication.events = s.publication.events := by
  exact ⟨by simp [acquire,Paper11.CachedGround.acquire,hf,hd],rfl,rfl,rfl,rfl⟩

theorem adopt_local {s t : State} {i : Nat} (h : adopt s i = some t) :
    ∃ p, Paper11.OwnedPublication.adopt s.publication i = some p ∧ t = ⟨p,s.cache⟩ := by
  cases hp : Paper11.OwnedPublication.adopt s.publication i with
  | none => simp [adopt,hp] at h
  | some p => simp [adopt,hp] at h; exact ⟨p,rfl,h.symm⟩
theorem publish_local {s t : State} {i : Nat} (h : publish s i = some t) :
    ∃ p, Paper11.OwnedPublication.publish s.publication i = some p ∧ t = ⟨p,s.cache⟩ := by
  cases hp : Paper11.OwnedPublication.publish s.publication i with
  | none => simp [publish,hp] at h
  | some p => simp [publish,hp] at h; exact ⟨p,rfl,h.symm⟩

theorem adopt_invariant {w : World} {s t : State} {i : Nat}
    (hs : Invariant w s) (h : adopt s i = some t) : Invariant w t := by
  obtain ⟨p,hp,rfl⟩ := adopt_local h
  refine ⟨?_,hs.cacheSound,Paper11.OwnedPublication.adopt_invariant hs.publicationSound hp⟩
  obtain ⟨g,_,rfl⟩ := Paper11.OwnedPublication.adopt_local hp
  exact hs.receiverEq
theorem publish_invariant {w : World} {s t : State} {i : Nat}
    (hs : Invariant w s) (h : publish s i = some t) : Invariant w t := by
  obtain ⟨p,hp,rfl⟩ := publish_local h
  refine ⟨?_,hs.cacheSound,Paper11.OwnedPublication.publish_invariant hs.publicationSound hp⟩
  obtain ⟨g,_,_,rfl⟩ := Paper11.OwnedPublication.publish_shape hp
  exact hs.receiverEq

theorem advance_local {w : World} {s t : State} {next : Nat}
    (h : advance w s next = some t) :
    Paper11.OwnedPublication.advance w s.publication next = some t.publication ∧
    Paper11.CachedGround.advance w s.cache next = some t.cache := by
  cases hp : Paper11.OwnedPublication.advance w s.publication next with
  | none => simp [advance,hp] at h
  | some p =>
    cases hc : Paper11.CachedGround.advance w s.cache next with
    | none => simp [advance,hp,hc] at h
    | some c => simp [advance,hp,hc] at h; subst t; exact ⟨rfl,rfl⟩

theorem advance_invariant {w : World} {s t : State} {next : Nat}
    (hs : Invariant w s) (h : advance w s next = some t) : Invariant w t := by
  obtain ⟨hp,hc⟩ := advance_local h
  refine ⟨?_,(Paper11.CachedGround.advance_frame hc).2.2.2.2.2.2,Paper11.OwnedPublication.advance_invariant hs.publicationSound hp⟩
  cases hr : Paper11.Guarded.execute (Paper11.PartialGroundBridge.observed w) s.cache.receiver (.advance next) with
  | none => simp [Paper11.CachedGround.advance,hr] at hc
  | some r =>
    simp [Paper11.CachedGround.advance,hr] at hc
    have hp' := hp
    simp [Paper11.OwnedPublication.advance,Paper11.PartialGroundBridge.advance,← hs.receiverEq,hr] at hp'
    rw [← hc,← hp']

def Command := Paper11.OwnedPublication.Command
-- The inherited fresh constructor selects the joined cache acquisition here.
def execute (w : World) (allow : Nat → Nat → Bool) (s : State) : Command → Option State
  | .fresh e S => acquire w allow s e S
  | .adopt i => adopt s i
  | .publish i => publish s i
  | .advance n => advance w s n
inductive Reachable (w : World) (legacy : Paper11.PartialGroundBridge.State) : State → Prop where
  | initial : Reachable w legacy (initialise legacy)
  | step {s t cmd allow} : Reachable w legacy s → execute w allow s cmd = some t → Reachable w legacy t

theorem reachable_invariant {w : World} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (h : Reachable w legacy s) : Invariant w s := by
  induction h with
  | initial => exact initial_invariant _ _
  | @step s t cmd allow _ he ih =>
    cases cmd with
    | fresh e S => exact acquire_invariant ih he
    | adopt i => exact adopt_invariant ih he
    | publish i => exact publish_invariant ih he
    | advance n => exact advance_invariant ih he

theorem execute_archive {w : World} {allow : Nat → Nat → Bool} {s t : State} {cmd : Command}
    (h : execute w allow s cmd = some t) : t.publication.archive = s.publication.archive := by
  cases cmd with
  | fresh e S => obtain ⟨d,out,_,rfl,_⟩ := acquire_local h; cases out <;> rfl
  | adopt i =>
    obtain ⟨p,hp,rfl⟩ := adopt_local h
    exact Paper11.OwnedPublication.execute_archive (c := .adopt i) (w := w) (allow := allow) hp
  | publish i =>
    obtain ⟨p,hp,rfl⟩ := publish_local h
    exact Paper11.OwnedPublication.execute_archive (c := .publish i) (w := w) (allow := allow) hp
  | advance n => exact Paper11.OwnedPublication.execute_archive (c := .advance n) (allow := allow) (advance_local h).1

theorem immutable_archive {w : World} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (h : Reachable w legacy s) : s.publication.archive = legacy := by
  induction h with
  | initial => rfl
  | step _ he ih => exact (execute_archive he).trans ih

theorem advance_strict_clear_history {w : World} {s t : State} {next : Nat}
    (h : advance w s next = some t) :
    s.cache.receiver.core.epoch < next ∧ t.cache.receiver.core.epoch = next ∧
    t.cache.qualified = [] ∧ t.publication.core.acquired = s.publication.core.acquired ∧
    t.publication.core.owned = s.publication.core.owned ∧
    t.publication.core.reports = s.publication.core.reports ∧
    t.publication.events = s.publication.events := by
  obtain ⟨hp,hc⟩ := advance_local h
  have hf := Paper11.CachedGround.advance_frame hc
  refine ⟨hf.1,hf.2.1,hf.2.2.1,?_⟩
  cases hu : Paper11.PartialGroundBridge.advance w s.publication.core next with
  | none => simp [Paper11.OwnedPublication.advance,hu] at hp
  | some u =>
    simp [Paper11.OwnedPublication.advance,hu] at hp
    rw [← hp]
    obtain ⟨ha,ho,hr⟩ := Paper11.PartialGroundBridge.advance_preserves_history hu
    exact ⟨ha,ho,hr,rfl⟩

theorem cached_owned_pipeline {w : World} {s : State} (hs : Invariant w s)
    (allow : Nat → Nat → Bool) (e : Expr) (S : List Nat) (n : Nat)
    (hp : ∀ k, k ∈ Paper11.CachedGround.missing s.cache S →
      allow s.cache.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w s.cache.receiver.core.epoch) = some n) :
    ∃ g t u v, acquire w allow s e S = some t ∧ adopt t 0 = some u ∧
      publish u 0 = some v ∧ g.True w ∧ g.expr = e ∧ g.value = n ∧
      g.epoch = s.publication.core.receiver.core.epoch ∧
      v.publication.events = .publish g :: .adopt g :: .acquire g :: s.publication.events ∧
      v.publication.core.reports = g :: s.publication.core.reports ∧
      v.publication.archive = s.publication.archive ∧
      v.cache = Paper11.CachedGround.filled w s.cache S := by
  let d := Paper11.CachedGround.filled w s.cache S
  let g : Ground := ⟨e,s.cache.receiver.core.epoch,S,Paper11.PartialGroundBridge.values d.receiver,n⟩
  have ha : Paper11.CachedGround.acquire w allow s.cache e S = some (d,some g) :=
    Paper11.CachedGround.permitted_acquire_exists hs.cacheSound allow S e n hp hd
  let t := install s d (some g)
  let u : State := ⟨{t.publication with
    core := {t.publication.core with owned := g :: t.publication.core.owned},
    events := .adopt g :: t.publication.events},d⟩
  let v : State := ⟨{u.publication with
    core := {u.publication.core with reports := g :: u.publication.core.reports},
    events := .publish g :: u.publication.events},d⟩
  refine ⟨g,t,u,v,?_,?_,?_,(Paper11.CachedGround.acquire_sound hs.cacheSound ha).2.1,rfl,rfl,?_,rfl,rfl,rfl,rfl⟩
  · simp [acquire,ha,t]
  · simp [adopt,Paper11.OwnedPublication.adopt,Paper11.PartialGroundBridge.adopt,t,install,lookup,u]
  · have he : g.epoch = d.receiver.core.epoch := rfl
    simp [publish,Paper11.OwnedPublication.publish,u,t,install,lookup,he,v]
  · exact congrArg (fun r : Paper11.Guarded.State => r.core.epoch) hs.receiverEq

theorem reachable_pipeline {w : World} {legacy : Paper11.PartialGroundBridge.State} {s : State}
    (hs : Reachable w legacy s) (allow : Nat → Nat → Bool) (e : Expr) (S : List Nat) (n : Nat)
    (hp : ∀ k, k ∈ Paper11.CachedGround.missing s.cache S → allow s.cache.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e S (w s.cache.receiver.core.epoch) = some n) :
    ∃ g v, Reachable w legacy v ∧ g.True w ∧ g.value = n ∧
      v.publication.core.reports = g :: s.publication.core.reports ∧ v.publication.archive = legacy := by
  obtain ⟨g,t,u,v,ht,hu,hv,hg,_,hn,_,_,hr,_,_⟩ := cached_owned_pipeline (reachable_invariant hs) allow e S n hp hd
  have rt : Reachable w legacy t := .step (cmd := .fresh e S) hs ht
  have ru : Reachable w legacy u := .step (cmd := .adopt 0) (allow := allow) rt hu
  have rv : Reachable w legacy v := .step (cmd := .publish 0) (allow := allow) ru hv
  exact ⟨g,v,rv,hg,hn,hr,immutable_archive rv⟩

theorem current_publication_truth {w : World} {s t : State} {i : Nat}
    (hs : Invariant w s) (h : publish s i = some t) :
    ∃ g, lookup s.publication.core.owned i = some g ∧
      Paper11.OwnedPublication.Event.acquire g ∈ s.publication.events ∧
      Paper11.OwnedPublication.Event.adopt g ∈ s.publication.events ∧
      g.epoch = s.cache.receiver.core.epoch ∧ g.True w ∧
      (Paper11.Footprint.evaluate g.expr (w s.cache.receiver.core.epoch)).1 = g.value ∧
      t.publication.core.reports = g :: s.publication.core.reports := by
  obtain ⟨p,hp,rfl⟩ := publish_local h
  obtain ⟨g,hl,he,rfl⟩ := Paper11.OwnedPublication.publish_shape hp
  have hm := Paper11.Guarded.lookup_mem hl
  have hi := hs.publicationSound
  have ha := hi.ownedAcquired g hm
  have ht := hi.trueAcquired g ha
  have he' : g.epoch = s.cache.receiver.core.epoch := by rw [hs.receiverEq]; exact he
  exact ⟨g,hl,hi.acquireEvent g ha,hi.adoptEvent g hm,he',ht,by simpa [he'] using ht.2,rfl⟩

#print axioms reachable_invariant
#print axioms immutable_archive
#print axioms acquire_actual_reads
#print axioms failed_decoder_retains_fill
#print axioms advance_strict_clear_history
#print axioms cached_owned_pipeline
#print axioms reachable_pipeline
#print axioms current_publication_truth
end Paper11.JoinedCachedPublication
