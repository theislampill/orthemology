import CapacityHandoffCompiler
namespace Paper11.CapacityHandoffCompiler
open Paper11.SelectedGroundHandoff
open Paper11.SelectedGroundHandoff.Certification

inductive Executes (w : World) (allow : Nat → Nat → Bool) (q : Target)
    (cost : List Nat → Nat) (budget : Nat) : State → List Command → State → Prop
  | nil (s) : Executes w allow q cost budget s [] s
  | cons {s t u cmd rest} : execute w allow q cost budget s cmd = some t →
      Executes w allow q cost budget t rest u → Executes w allow q cost budget s (cmd :: rest) u

theorem run_success_iff {w allow q cost budget s cmds t} :
    (run w allow q cost budget s cmds).ok = true ∧
      (run w allow q cost budget s cmds).state = t ↔
    Executes w allow q cost budget s cmds t := by
  induction cmds generalizing s with
  | nil => simp only [run]; constructor
           · rintro ⟨_,rfl⟩; exact .nil _
           · intro h; cases h; exact ⟨True.intro,rfl⟩
  | cons cmd rest ih =>
    constructor
    · intro h
      cases he : execute w allow q cost budget s cmd with
      | none => simp [run,he] at h
      | some u => exact .cons he (ih.mp (by simpa [run,he] using h))
    · intro h
      cases h with
      | cons he hr => simpa [run,he] using ih.mpr hr

theorem executes_append {w allow q cost budget s xs ys t} :
    Executes w allow q cost budget s (xs ++ ys) t ↔
    ∃ u, Executes w allow q cost budget s xs u ∧ Executes w allow q cost budget u ys t := by
  induction xs generalizing s with
  | nil =>
    constructor
    · intro h; exact ⟨s,.nil _,h⟩
    · rintro ⟨u,hu,ht⟩; cases hu; exact ht
  | cons cmd rest ih =>
    constructor
    · intro h
      cases h with
      | cons he hr =>
        obtain ⟨u,h1,h2⟩ := ih.mp hr
        exact ⟨u,.cons he h1,h2⟩
    · rintro ⟨u,hu,ht⟩
      cases hu with
      | cons he hr => exact .cons he (ih.mpr ⟨u,hr,ht⟩)

theorem executes_enable_frame {w allow q cost budget s t} {resources : List Nat}
    (h : Executes w allow q cost budget s (resources.map Command.enable) t) :
    t.joined = s.joined ∧ t.next = s.next ∧ t.selected = s.selected ∧
    t.routes = s.routes ∧ t.retired = s.retired := by
  induction resources generalizing s with
  | nil => cases h; exact ⟨rfl,rfl,rfl,rfl,rfl⟩
  | cons k ks ih =>
    cases h with
    | cons he hr =>
      have hh := (execute_local he).1
      change some (enableState s k) = _ at hh
      cases Option.some.inj hh
      have ht := ih hr
      unfold enableState at ht
      split at ht <;> exact ht

-- A failed interpreter stops at the first denied primitive, after an exact
-- executable command prefix. This is stronger than bare reachability.
theorem run_failure_prefix {w allow q cost budget s cmds}
    (h : (run w allow q cost budget s cmds).ok = false) :
    ∃ before cmd after, cmds = before ++ cmd :: after ∧
      Executes w allow q cost budget s before (run w allow q cost budget s cmds).state ∧
      execute w allow q cost budget (run w allow q cost budget s cmds).state cmd = none := by
  induction cmds generalizing s with
  | nil => simp [run] at h
  | cons cmd rest ih =>
    cases he : execute w allow q cost budget s cmd with
    | none => exact ⟨[],cmd,rest,rfl,by simpa [run,he] using Executes.nil (w := w) (allow := allow) (q := q) (cost := cost) (budget := budget) s,by simpa [run,he] using he⟩
    | some t =>
      have ht : (run w allow q cost budget t rest).ok = false := by simpa [run,he] using h
      obtain ⟨before,denied,after,hrest,hprefix,hfail⟩ := ih ht
      refine ⟨cmd :: before,denied,after,by simp [hrest],?_,?_⟩
      · simpa [run,he] using Executes.cons he hprefix
      · simpa [run,he] using hfail

#print axioms run_failure_prefix

-- Successful compilation necessarily exposes this exact protocol. No arbitrary
-- retained head can pass the fresh guard. The intermediate states are actual
-- committed calls, not existentially fabricated postconditions.
theorem successful_handoff_protocol {w allow q cost budget s d}
    (hs : (handoff w allow q cost budget s d).ok = true) :
    ∃ enabled acquired adopted registered selected final,
      Executes w allow q cost budget s (d.acquisition.map Command.enable) enabled ∧
      enabled.joined = s.joined ∧
      coreStep w allow enabled (.acquire q.expr d.keys) = some acquired ∧
      acquired.joined.publication.core.acquired.length = enabled.joined.publication.core.acquired.length + 1 ∧
      coreStep w allow acquired (.adopt 0) = some adopted ∧
      register q adopted 0 d.maintenance = some registered ∧
      select q registered s.next = some selected ∧
      retire q selected ((s.enabled ++ d.acquisition).filter (fun k => !(d.maintenance.contains k))) s.selected.toList = some final ∧
      final = (handoff w allow q cost budget s d).state ∧
      ∃ cache ground,
        Paper11.CachedGround.fill w allow enabled.joined.cache d.keys = some cache ∧
        Paper11.PartialGroundBridge.derive cache.receiver q.expr d.keys = some ground ∧
        acquired.joined.publication.core.acquired = ground :: enabled.joined.publication.core.acquired ∧
        acquired.joined.publication.events = .acquire ground :: enabled.joined.publication.events := by
  have hx := (run_success_iff).mp (And.intro hs rfl)
  change Executes w allow q cost budget s (_ ++ _) _ at hx
  obtain ⟨a,hen,ht⟩ := executes_append.mp hx
  have hf := executes_enable_frame hen
  cases ht with
  | cons he1 ht => cases ht with
    | cons he2 ht => cases ht with
      | cons he3 ht => cases ht with
        | cons he4 ht => cases ht with
          | cons he5 ht => cases ht with
            | cons he6 ht => cases ht with
              | nil =>
                have h1 := (execute_local he1).1
                have h2 := (execute_local he2).1
                have h3 := (execute_local he3).1
                have h4 := (execute_local he4).1
                have h5 := (execute_local he5).1
                have h6 := (execute_local he6).1
                simp only [rawExecute] at h2
                split at h2
                · rename_i hlen
                  cases Option.some.inj h2
                  have ha := coreStep_local h1
                  obtain ⟨j,hj,hshape⟩ := ha
                  have hlen' : j.publication.core.acquired.length = a.joined.publication.core.acquired.length + 1 := by
                    simpa [hshape,hf.1] using hlen
                  obtain ⟨cache,g,hfill,hderive,_,hacq,hevent⟩ := (fresh_acquisition_iff hj).mp hlen'
                  refine ⟨a,_,_,_,_,_,hen,hf.1,h1,?_,h3,h4,h5,h6,rfl,cache,g,hfill,hderive,?_,?_⟩
                  · simpa [hf.1] using hlen
                  · simpa [hshape] using hacq
                  · simpa [hshape] using hevent
                · contradiction

-- Sufficient support and permission imply actual fresh acquisition, even when
-- all legitimate cache entries are reused. They are NOT supplied by capacity.
theorem permitted_fresh_exists {w allow s e keys n}
    (hi : Paper11.JoinedCachedPublication.Invariant w s)
    (hp : ∀ k, k ∈ Paper11.CachedGround.missing s.cache keys → allow s.cache.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode e keys (w s.cache.receiver.core.epoch) = some n) :
    ∃ t g, Paper11.JoinedCachedPublication.acquire w allow s e keys = some t ∧
      t.publication.core.acquired = g :: s.publication.core.acquired ∧
      t.publication.core.acquired.length = s.publication.core.acquired.length + 1 ∧
      g.expr = e ∧ g.value = n ∧ g.epoch = s.publication.core.receiver.core.epoch ∧
      Certified g := by
  let cache := Paper11.CachedGround.filled w s.cache keys
  let g : Ground := ⟨e,s.cache.receiver.core.epoch,keys,Paper11.PartialGroundBridge.values cache.receiver,n⟩
  have ha := Paper11.CachedGround.permitted_acquire_exists hi.cacheSound allow keys e n hp hd
  have hd' := Paper11.CachedGround.filled_derive_exists hi.cacheSound keys e n hd
  refine ⟨Paper11.JoinedCachedPublication.install s cache (some g),g,?_,rfl,?_,rfl,rfl,?_,derive_certified hd'⟩
  · simp [Paper11.JoinedCachedPublication.acquire,ha,cache,g]
  · simp [Paper11.JoinedCachedPublication.install]
  · exact congrArg (fun r : Paper11.Guarded.State => r.core.epoch) hi.receiverEq

theorem fresh_adoption_events {w allow a b g tail}
    (hg : a.joined.publication.core.acquired = g :: tail)
    (ha : coreStep w allow a (.adopt 0) = some b) :
    b.joined.publication.core.owned = g :: a.joined.publication.core.owned ∧
    b.joined.publication.events = .adopt g :: a.joined.publication.events := by
  obtain ⟨j,hj,rfl⟩ := coreStep_local ha
  obtain ⟨p,hp,rfl⟩ := Paper11.JoinedCachedPublication.adopt_local hj
  obtain ⟨g',hl,rfl⟩ := Paper11.OwnedPublication.adopt_local hp
  simp [hg,Paper11.Guarded.lookup] at hl
  subst g'
  exact ⟨rfl,rfl⟩

theorem fresh_registration_selected {q b c e g tail resources id}
    (hg : b.joined.publication.core.owned = g :: tail)
    (hr : register q b 0 resources = some c)
    (hs : select q c id = some e) (hid : id = b.next) :
    c.routes = ⟨b.next,g,resources⟩ :: b.routes ∧
    e.selected = some b.next ∧ e.routes = c.routes := by
  obtain ⟨g',hl,_,rfl⟩ := register_local hr
  simp [hg,Paper11.Guarded.lookup] at hl
  subst g'
  obtain ⟨_,rfl⟩ := select_local hs
  subst id
  exact ⟨rfl,rfl,rfl⟩

#print axioms fresh_adoption_events
#print axioms fresh_registration_selected
#print axioms run_success_iff
#print axioms successful_handoff_protocol
#print axioms permitted_fresh_exists
end Paper11.CapacityHandoffCompiler
