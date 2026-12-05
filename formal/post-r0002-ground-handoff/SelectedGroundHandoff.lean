import JoinedCachedPublication

/- Collaborator implementation of PRINCIPAL_SELECTED_HANDOFF_DESIGN.md.
   Handles identify registrations, not independent evidence. Maintenance lists
   are declared engineering contracts. No human warrant or revocation truth. -/
namespace Paper11.SelectedGroundHandoff
open Paper11.Guarded (lookup lookup_mem)
abbrev Ground := Paper11.JoinedCachedPublication.Ground
abbrev Expr := Paper11.JoinedCachedPublication.Expr
abbrev World := Paper11.JoinedCachedPublication.World
structure Target where
  expr : Expr
  epoch : Nat
  value : Nat
structure Route where
  id : Nat
  ground : Ground
  resources : List Nat
structure State where
  joined : Paper11.JoinedCachedPublication.State
  routes : List Route := []
  next : Nat := 0
  selected : Option Nat := none
  enabled : List Nat := []
  retired : List Nat := []
def initialise (j : Paper11.JoinedCachedPublication.State) (resources : List Nat) : State :=
  { joined := j, enabled := resources }
def Matches (q : Target) (g : Ground) : Prop :=
  g.expr = q.expr ∧ g.epoch = q.epoch ∧ g.value = q.value
instance (q : Target) (g : Ground) : Decidable (Matches q g) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))
def Operational (q : Target) (s : State) (r : Route) : Prop :=
  r.id ∉ s.retired ∧ (∀ k ∈ r.resources, k ∈ s.enabled) ∧ Matches q r.ground
instance (q : Target) (s : State) (r : Route) : Decidable (Operational q s r) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))
def eligible (q : Target) (s : State) (id : Nat) : Bool :=
  s.routes.any (fun r => decide (r.id = id ∧ Operational q s r))
def covered (q : Target) (s : State) : Bool :=
  match s.selected with | none => false | some id => eligible q s id
def Eligible (q : Target) (s : State) (r : Route) : Prop :=
  r ∈ s.routes ∧ Operational q s r ∧
  r.ground ∈ s.joined.publication.core.owned ∧ r.ground ∈ s.joined.publication.core.acquired
def Coverage (q : Target) (s : State) : Prop :=
  ∃ r, s.selected = some r.id ∧ Eligible q s r
structure Invariant (w : World) (q : Target) (s : State) : Prop where
  joined : Paper11.JoinedCachedPublication.Invariant w s.joined
  epoch : s.joined.publication.core.receiver.core.epoch = q.epoch
  provenance : ∀ r ∈ s.routes, r.ground ∈ s.joined.publication.core.owned ∧ Matches q r.ground
  fresh : ∀ r ∈ s.routes, r.id < s.next
  unique : ∀ a ∈ s.routes, ∀ b ∈ s.routes, a.id = b.id → a = b

theorem eligible_iff (q : Target) (s : State) (id : Nat) :
    eligible q s id = true ↔ ∃ r ∈ s.routes, r.id = id ∧ Operational q s r := by
  simp [eligible]
theorem covered_iff {w q s} (hi : Invariant w q s) : covered q s = true ↔ Coverage q s := by
  unfold covered Coverage
  cases hs : s.selected with
  | none => simp [Eligible, hs]
  | some id =>
    rw [eligible_iff]
    constructor
    · rintro ⟨r,hr,he,ho⟩
      have hp := (hi.provenance r hr).1
      exact ⟨r,congrArg some he.symm,hr,ho,hp,hi.joined.publicationSound.ownedAcquired _ hp⟩
    · rintro ⟨r,he,hr,ho,_,_⟩
      exact ⟨r,hr,(Option.some.inj he).symm,ho⟩
theorem registered_true {w q s} (hi : Invariant w q s) {r} (hr : r ∈ s.routes) :
    r.ground.True w ∧ Matches q r.ground := by
  have hp := hi.provenance r hr
  exact ⟨hi.joined.publicationSound.trueAcquired _ (hi.joined.publicationSound.ownedAcquired _ hp.1),hp.2⟩

def addRoute (s : State) (g : Ground) (resources : List Nat) : State :=
  {s with routes := ⟨s.next,g,resources⟩ :: s.routes, next := s.next + 1}
def register (q : Target) (s : State) (index : Nat) (resources : List Nat) : Option State := do
  let g ← lookup s.joined.publication.core.owned index
  if Matches q g then some (addRoute s g resources) else none
def select (q : Target) (s : State) (id : Nat) : Option State :=
  if eligible q s id then some {s with selected := some id} else none
def candidate (s : State) (resources routes : List Nat) : State :=
  {s with enabled := s.enabled.filter (fun k => !(resources.contains k)), retired := routes ++ s.retired}
def retire (q : Target) (s : State) (resources routes : List Nat) : Option State :=
  let t := candidate s resources routes
  if covered q t then some t else none
-- Refusal returns the exact pre-state, rather than a partially disabled state.
def commit (s : State) (result : Option State) : Bool × State :=
  match result with | none => (false,s) | some t => (true,t)
theorem refusal_unchanged (s : State) : commit s none = (false,s) := rfl

theorem register_local {q s t i resources} (h : register q s i resources = some t) :
    ∃ g, lookup s.joined.publication.core.owned i = some g ∧ Matches q g ∧ t = addRoute s g resources := by
  unfold register at h
  cases hl : lookup s.joined.publication.core.owned i with
  | none => simp [hl] at h
  | some g =>
    simp [hl] at h
    exact ⟨g,rfl,h.1,h.2.symm⟩

theorem addRoute_invariant {w q s g resources} (hi : Invariant w q s)
    (hg : g ∈ s.joined.publication.core.owned) (hm : Matches q g) :
    Invariant w q (addRoute s g resources) := by
  refine ⟨hi.joined,hi.epoch,?_,?_,?_⟩
  · intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact ⟨hg,hm⟩
    · exact hi.provenance r hr
  · intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact Nat.lt_succ_self _
    · exact Nat.lt_succ_of_lt (hi.fresh r hr)
  · intro a ha b hb he
    rcases List.mem_cons.mp ha with rfl | ha <;> rcases List.mem_cons.mp hb with rfl | hb
    · rfl
    · have hh := hi.fresh b hb; simp only at he; omega
    · have hh := hi.fresh a ha; simp only at he; omega
    · exact hi.unique a ha b hb he

theorem register_invariant {w q s t i resources} (hi : Invariant w q s)
    (h : register q s i resources = some t) : Invariant w q t := by
  obtain ⟨g,hl,hm,rfl⟩ := register_local h
  exact addRoute_invariant hi (lookup_mem hl) hm

theorem select_local {q s t id} (h : select q s id = some t) :
    eligible q s id = true ∧ t = {s with selected := some id} := by
  unfold select at h
  split at h
  · exact ⟨by assumption,(Option.some.inj h).symm⟩
  · contradiction

theorem select_invariant {w q s t id} (hi : Invariant w q s)
    (h : select q s id = some t) : Invariant w q t := by
  obtain ⟨_,rfl⟩ := select_local h
  exact ⟨hi.joined,hi.epoch,hi.provenance,hi.fresh,hi.unique⟩

theorem candidate_invariant {w q s resources routes} (hi : Invariant w q s) :
    Invariant w q (candidate s resources routes) :=
  ⟨hi.joined,hi.epoch,hi.provenance,hi.fresh,hi.unique⟩

theorem retire_local {q s t resources routes} (h : retire q s resources routes = some t) :
    t = candidate s resources routes ∧ covered q t = true := by
  simp only [retire] at h
  split at h
  · have he := (Option.some.inj h).symm
    exact ⟨he,he ▸ (by assumption)⟩
  · contradiction

theorem retire_invariant {w q s t resources routes} (hi : Invariant w q s)
    (h : retire q s resources routes = some t) : Invariant w q t := by
  obtain ⟨rfl,_⟩ := retire_local h
  exact ⟨hi.joined,hi.epoch,hi.provenance,hi.fresh,hi.unique⟩

theorem addRoute_coverage {q s g resources} (hc : Coverage q s) : Coverage q (addRoute s g resources) := by
  obtain ⟨r,hs,hr,ho,hown,hacq⟩ := hc
  exact ⟨r,hs,List.mem_cons_of_mem _ hr,ho,hown,hacq⟩
theorem select_coverage {w q s t id} (hi : Invariant w q s) (h : select q s id = some t) : Coverage q t := by
  obtain ⟨he,rfl⟩ := select_local h
  exact (covered_iff (s := {s with selected := some id})
    ⟨hi.joined,hi.epoch,hi.provenance,hi.fresh,hi.unique⟩).mp he

theorem retire_coverage {w q s t resources routes} (hi : Invariant w q s)
    (h : retire q s resources routes = some t) : Coverage q t :=
  (covered_iff (retire_invariant hi h)).mp (retire_local h).2

theorem unsafe_retirement_refused {w q s resources routes} (hi : Invariant w q s)
    (h : ¬ Coverage q (candidate s resources routes)) :
    retire q s resources routes = none ∧ commit s (retire q s resources routes) = (false,s) := by
  have hh : covered q (candidate s resources routes) ≠ true := fun hc => h ((covered_iff (candidate_invariant hi)).mp hc)
  have hn : retire q s resources routes = none := by simp [retire,hh]
  exact ⟨hn,by rw [hn]; rfl⟩

-- Only actual joined acquisition and adoption are admitted inside an episode.
inductive CoreCommand where
  | acquire (expr : Expr) (keys : List Nat)
  | adopt (index : Nat)
def coreExecute (w : World) (allow : Nat → Nat → Bool) (s : Paper11.JoinedCachedPublication.State) : CoreCommand → Option Paper11.JoinedCachedPublication.State
  | .acquire e S => Paper11.JoinedCachedPublication.acquire w allow s e S
  | .adopt i => Paper11.JoinedCachedPublication.adopt s i
structure CoreFrame (s t : Paper11.JoinedCachedPublication.State) : Prop where
  epoch : t.publication.core.receiver.core.epoch = s.publication.core.receiver.core.epoch
  archive : t.publication.archive = s.publication.archive
  owned : ∀ g, g ∈ s.publication.core.owned → g ∈ t.publication.core.owned
  acquired : ∀ g, g ∈ s.publication.core.acquired → g ∈ t.publication.core.acquired

theorem core_frame {w allow s t cmd} (hi : Paper11.JoinedCachedPublication.Invariant w s) (h : coreExecute w allow s cmd = some t) : CoreFrame s t := by
  cases cmd with
  | acquire e S =>
    obtain ⟨d,out,_,rfl,hf,_⟩ := Paper11.JoinedCachedPublication.acquire_local h
    have hd : d.receiver.core.epoch = s.cache.receiver.core.epoch := by
      unfold Paper11.CachedGround.fill at hf
      split at hf
      · cases Option.some.inj hf; rfl
      · contradiction
    -- Joined consistency transfers the unchanged cache epoch to publication.
    cases out <;> simp only [Paper11.JoinedCachedPublication.install]
    all_goals refine ⟨?_,rfl,fun _ hm => hm,?_⟩
    all_goals try exact fun _ hm => hm
    all_goals try exact fun _ hm => List.mem_cons_of_mem _ hm
    all_goals exact hd.trans (congrArg (fun r : Paper11.Guarded.State => r.core.epoch) hi.receiverEq)
  | adopt i =>
    obtain ⟨p,hp,rfl⟩ := Paper11.JoinedCachedPublication.adopt_local h
    obtain ⟨g,_,rfl⟩ := Paper11.OwnedPublication.adopt_local hp
    exact ⟨rfl,rfl,fun _ hm => List.mem_cons_of_mem _ hm,fun _ hm => hm⟩


theorem core_invariant {w allow s t cmd} (hi : Paper11.JoinedCachedPublication.Invariant w s)
    (h : coreExecute w allow s cmd = some t) : Paper11.JoinedCachedPublication.Invariant w t := by
  cases cmd with
  | acquire e S => exact Paper11.JoinedCachedPublication.acquire_invariant hi h
  | adopt i => exact Paper11.JoinedCachedPublication.adopt_invariant hi h

def coreStep (w : World) (allow : Nat → Nat → Bool) (s : State) (cmd : CoreCommand) : Option State :=
  (coreExecute w allow s.joined cmd).map (fun j => {s with joined := j})
theorem coreStep_local {w allow s t cmd} (h : coreStep w allow s cmd = some t) :
    ∃ j, coreExecute w allow s.joined cmd = some j ∧ t = {s with joined := j} := by
  cases he : coreExecute w allow s.joined cmd with
  | none => simp [coreStep,he] at h
  | some j => simp [coreStep,he] at h; exact ⟨j,rfl,h.symm⟩
theorem coreStep_invariant {w q allow s t cmd} (hi : Invariant w q s)
    (h : coreStep w allow s cmd = some t) : Invariant w q t := by
  obtain ⟨j,hj,rfl⟩ := coreStep_local h
  have hf := core_frame hi.joined hj
  refine ⟨core_invariant hi.joined hj,hf.epoch.trans hi.epoch,?_,hi.fresh,hi.unique⟩
  intro r hr
  exact ⟨hf.owned _ (hi.provenance r hr).1,(hi.provenance r hr).2⟩
theorem coreStep_coverage {w q allow s t cmd} (hi : Invariant w q s)
    (hc : Coverage q s) (h : coreStep w allow s cmd = some t) : Coverage q t := by
  obtain ⟨j,hj,rfl⟩ := coreStep_local h
  have hf := core_frame hi.joined hj
  obtain ⟨r,hs,hr,ho,hown,hacq⟩ := hc
  exact ⟨r,hs,hr,ho,hf.owned _ hown,hf.acquired _ hacq⟩
inductive Command where
  | core (cmd : CoreCommand)
  | register (index : Nat) (resources : List Nat)
  | select (id : Nat)
  | retire (resources routes : List Nat)
def execute (w : World) (allow : Nat → Nat → Bool) (q : Target) (s : State) : Command → Option State
  | .core cmd => coreStep w allow s cmd
  | .register i resources => register q s i resources
  | .select id => select q s id
  | .retire resources routes => retire q s resources routes

theorem execute_invariant {w q allow s t cmd} (hi : Invariant w q s)
    (h : execute w allow q s cmd = some t) : Invariant w q t := by
  cases cmd with
  | core c => exact coreStep_invariant hi h
  | register i resources => exact register_invariant hi h
  | select id => exact select_invariant hi h
  | retire resources routes => exact retire_invariant hi h

theorem successful_preserves_coverage {w q allow s t cmd} (hi : Invariant w q s)
    (hc : Coverage q s) (h : execute w allow q s cmd = some t) : Coverage q t := by
  cases cmd with
  | core c => exact coreStep_coverage hi hc h
  | register i resources =>
    obtain ⟨g,_,_,rfl⟩ := register_local h
    exact addRoute_coverage hc
  | select id => exact select_coverage hi h
  | retire resources routes => exact retire_coverage hi h

structure Frame (s t : State) : Prop where
  core : CoreFrame s.joined t.joined
  records : ∀ r ∈ s.routes, r ∈ t.routes

theorem identity_core_frame (j : Paper11.JoinedCachedPublication.State) : CoreFrame j j :=
  ⟨rfl,rfl,fun _ h => h,fun _ h => h⟩
theorem execute_frame {w q allow s t cmd} (hi : Invariant w q s)
    (h : execute w allow q s cmd = some t) : Frame s t := by
  cases cmd with
  | core c =>
    obtain ⟨j,hj,rfl⟩ := coreStep_local h
    exact ⟨core_frame hi.joined hj,fun _ h => h⟩
  | register i resources =>
    obtain ⟨g,_,_,rfl⟩ := register_local h
    exact ⟨identity_core_frame _,fun _ h => List.mem_cons_of_mem _ h⟩
  | select id =>
    obtain ⟨_,rfl⟩ := select_local h
    exact ⟨identity_core_frame _,fun _ h => h⟩
  | retire resources routes =>
    obtain ⟨rfl,_⟩ := retire_local h
    exact ⟨identity_core_frame _,fun _ h => h⟩

-- A separate reachability relation, with one protected target and no advance.
inductive Reachable (w : World) (q : Target) (base : State) : State → Prop where
  | initial : Reachable w q base base
  | step {s t cmd allow} : Reachable w q base s → execute w allow q s cmd = some t → Reachable w q base t

theorem initial_invariant {w q j resources} (hi : Paper11.JoinedCachedPublication.Invariant w j)
    (he : j.publication.core.receiver.core.epoch = q.epoch) : Invariant w q (initialise j resources) := by
  refine ⟨hi,he,?_,?_,?_⟩ <;> simp [initialise]
theorem reachable_invariant {w q base s} (hi : Invariant w q base)
    (hr : Reachable w q base s) : Invariant w q s := by
  induction hr with
  | initial => exact hi
  | step _ h ih => exact execute_invariant ih h

theorem reachable_grounded_unique {w q base s} (hi : Invariant w q base)
    (hr : Reachable w q base s) :
    (∀ r ∈ s.routes, r.ground.True w ∧ Matches q r.ground) ∧
    (∀ a ∈ s.routes, ∀ b ∈ s.routes, a.id = b.id → a = b) :=
  ⟨fun _ h => registered_true (reachable_invariant hi hr) h,(reachable_invariant hi hr).unique⟩
theorem reachable_coverage {w q base s} (hi : Invariant w q base) (hc : Coverage q base)
    (hr : Reachable w q base s) : Coverage q s := by
  induction hr with
  | initial => exact hc
  | step hs h ih => exact successful_preserves_coverage (reachable_invariant hi hs) ih h

theorem reachable_frame {w q base s} (hi : Invariant w q base)
    (hr : Reachable w q base s) : Frame base s := by
  induction hr with
  | initial => exact ⟨identity_core_frame _,fun _ h => h⟩
  | step hs h ih =>
    have hf := execute_frame (reachable_invariant hi hs) h
    exact ⟨⟨hf.core.epoch.trans ih.core.epoch,hf.core.archive.trans ih.core.archive,
      fun g hg => hf.core.owned g (ih.core.owned g hg),
      fun g hg => hf.core.acquired g (ih.core.acquired g hg)⟩,
      fun r hh => hf.records r (ih.records r hh)⟩

-- Constructive handoff: registration, explicit selection, then guarded retirement.
-- Surviving dependencies and a non-retired fresh handle are explicit premises.
theorem register_select_retire {w q s i g resources disabled retiring}
    (hi : Invariant w q s) (hc : Coverage q s)
    (hl : lookup s.joined.publication.core.owned i = some g) (hm : Matches q g)
    (hen : ∀ k ∈ resources, k ∈ s.enabled)
    (hsurvive : ∀ k ∈ resources, k ∉ disabled)
    (hfresh : s.next ∉ s.retired) (hkeep : s.next ∉ retiring) :
    ∃ a b c, register q s i resources = some a ∧
      select q a s.next = some b ∧ retire q b disabled retiring = some c ∧
      Coverage q a ∧ Coverage q b ∧ Coverage q c ∧
      b.selected = some s.next ∧ c.routes = a.routes ∧ c.joined = s.joined := by
  let r : Route := ⟨s.next,g,resources⟩
  let a := addRoute s g resources
  let b : State := {a with selected := some s.next}
  let c := candidate b disabled retiring
  have ha : register q s i resources = some a := by simp [register,hl,hm,a]
  have hai := register_invariant hi ha
  have hrop : Operational q a r := ⟨hfresh,hen,hm⟩
  have hae : eligible q a s.next = true := (eligible_iff _ _ _).mpr ⟨r,List.mem_cons_self,rfl,hrop⟩
  have hb : select q a s.next = some b := by simp [select,hae,b]
  have hbi := select_invariant hai hb
  have hres : ∀ k ∈ resources, k ∈ c.enabled := by
    intro k hk
    simpa [c,candidate] using And.intro (hen k hk) (hsurvive k hk)
  have hret : r.id ∉ c.retired := by
    simp only [c,candidate,List.mem_append,not_or]
    exact ⟨hkeep,hfresh⟩
  have hce : eligible q c s.next = true :=
    (eligible_iff _ _ _).mpr ⟨r,List.mem_cons_self,rfl,hret,hres,hm⟩
  have hcc : covered q c = true := hce
  have ht : retire q b disabled retiring = some c := by simp [retire,show covered q (candidate b disabled retiring) = true from hcc,c]
  exact ⟨a,b,c,ha,hb,ht,addRoute_coverage hc,select_coverage hai hb,
    retire_coverage hbi ht,rfl,rfl,rfl⟩


-- Lookup-established membership, not a caller-supplied provenance flag.
theorem registered_provenance {w q s} (hi : Invariant w q s) {r} (hr : r ∈ s.routes) :
    r.ground ∈ s.joined.publication.core.owned ∧
    r.ground ∈ s.joined.publication.core.acquired ∧
    Paper11.OwnedPublication.Event.acquire r.ground ∈ s.joined.publication.events ∧
    Paper11.OwnedPublication.Event.adopt r.ground ∈ s.joined.publication.events ∧
    r.ground.True w ∧ Matches q r.ground := by
  have ho := (hi.provenance r hr).1
  have ha := hi.joined.publicationSound.ownedAcquired _ ho
  exact ⟨ho,ha,hi.joined.publicationSound.acquireEvent _ ha,
    hi.joined.publicationSound.adoptEvent _ ho,registered_true hi hr⟩

#print axioms eligible
#print axioms register
#print axioms registered_provenance

#print axioms registered_true
#print axioms reachable_invariant
#print axioms reachable_grounded_unique
#print axioms successful_preserves_coverage
#print axioms reachable_coverage
#print axioms reachable_frame
#print axioms unsafe_retirement_refused
#print axioms register_select_retire
end Paper11.SelectedGroundHandoff
