import CapacityProtocol
namespace Paper11.CapacityHandoffCompiler
open Paper11.SelectedGroundHandoff
-- Includes extensionality for equal finite memberships, so duplicate list
-- entries and ordering cannot silently change declared set-resource costs.
def SetMonotone (cost : List Nat → Nat) : Prop :=
  ∀ xs ys, (∀ k ∈ xs, k ∈ ys) → cost xs ≤ cost ys

def enabledAll (s : State) : List Nat → State
  | [] => s
  | k :: ks => enabledAll (enableState s k) ks

theorem enable_members (s : State) (k j : Nat) :
    j ∈ (enableState s k).enabled ↔ j ∈ s.enabled ∨ j = k := by
  unfold enableState
  split
  · rename_i hk
    constructor
    · exact Or.inl
    · rintro (h | rfl) <;> assumption
  · simp [or_comm]

theorem enabledAll_members (s : State) (resources : List Nat) (j : Nat) :
    j ∈ (enabledAll s resources).enabled ↔ j ∈ s.enabled ∨ j ∈ resources := by
  induction resources generalizing s with
  | nil => simp [enabledAll]
  | cons k ks ih => simp [enabledAll,ih,enable_members,or_assoc]

theorem enable_complete {w allow q cost budget s resources}
    (hm : SetMonotone cost) (hb : cost (s.enabled ++ resources) ≤ budget) :
    Executes w allow q cost budget s (resources.map Command.enable) (enabledAll s resources) := by
  induction resources generalizing s with
  | nil => exact .nil _
  | cons k ks ih =>
    have hsub : ∀ j ∈ (enableState s k).enabled ++ ks, j ∈ s.enabled ++ k :: ks := by
      intro j hj
      simpa [List.mem_append,enable_members,List.mem_cons,or_assoc] using hj
    have hbudget := Nat.le_trans (hm _ _ hsub) hb
    have hsingle : cost (enableState s k).enabled ≤ budget :=
      Nat.le_trans (hm _ _ (fun j hj => List.mem_append_left _ hj)) hbudget
    have he : execute w allow q cost budget s (.enable k) = some (enableState s k) := by
      simp [execute,rawExecute,hsingle]
    exact .cons he (ih hbudget)

theorem executes_reachable {w allow q cost budget s cmds t}
    (h : Executes w allow q cost budget s cmds t) : Reachable w q cost budget s t := by
  induction h with
  | nil => exact .initial
  | cons he _ ih => exact reachable_trans (.step .initial he) ih

theorem execute_of_raw {w allow q cost budget s t cmd}
    (h : rawExecute w allow q s cmd = some t) (hb : cost t.enabled ≤ budget) :
    execute w allow q cost budget s cmd = some t := by simp [execute,h,hb]

-- Actual service premises are independent of the capacity inequality. This
-- theorem uses the actual enabled set E, not merely a selected route's M_i.
theorem qualified_handoff_completes {w allow q cost budget s d}
    (hi : Invariant w q s) (hc : Coverage q s)
    (hm : SetMonotone cost) (hb : cost (s.enabled ++ d.acquisition) ≤ budget)
    (hp : ∀ k, k ∈ Paper11.CachedGround.missing s.joined.cache d.keys →
      allow s.joined.cache.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode q.expr d.keys
      (w s.joined.cache.receiver.core.epoch) = some q.value)
    (hfresh : s.next ∉ s.retired) :
    (handoff w allow q cost budget s d).ok = true := by
  let a := enabledAll s d.acquisition
  have hen : Executes w allow q cost budget s (d.acquisition.map Command.enable) a := enable_complete hm hb
  have haf := executes_enable_frame hen
  have har := executes_reachable hen
  have hai := reachable_invariant hi har
  have hac := reachable_coverage hi hc har
  have hab : cost a.enabled ≤ budget := by
    apply Nat.le_trans (hm a.enabled (s.enabled ++ d.acquisition) ?_) hb
    intro k hk
    exact List.mem_append.mpr ((enabledAll_members s d.acquisition k).mp hk)
  obtain ⟨j,g,hj,hgj,hlen,hge,hgv,hgep,_⟩ := permitted_fresh_exists hai.joined
    (by simpa [haf.1] using hp) (by simpa [haf.1] using hd)
  let b : State := {a with joined := j}
  have h1 : coreStep w allow a (.acquire q.expr d.keys) = some b := by simp [coreStep,coreExecute,hj,b]
  have hbi := coreStep_invariant hai h1
  have hbc := coreStep_coverage hai hac h1
  let c : State := {b with joined :=
    ⟨{j.publication with
        core := {j.publication.core with owned := g :: j.publication.core.owned}
        events := .adopt g :: j.publication.events},j.cache⟩}
  have h2 : coreStep w allow b (.adopt 0) = some c := by
    simp [coreStep,coreExecute,Paper11.JoinedCachedPublication.adopt,Paper11.OwnedPublication.adopt,
      Paper11.PartialGroundBridge.adopt,Paper11.Guarded.lookup,b,hgj,c]
  have hci := coreStep_invariant hbi h2
  have hcc := coreStep_coverage hbi hbc h2
  have hlook : Paper11.Guarded.lookup c.joined.publication.core.owned 0 = some g := rfl
  have hmatch : Matches q g := ⟨hge,hgep.trans hai.epoch,hgv⟩
  let disabled := (s.enabled ++ d.acquisition).filter (fun k => !(d.maintenance.contains k))
  have hres : ∀ k ∈ d.maintenance, k ∈ c.enabled := by
    intro k hk
    exact (enabledAll_members s d.acquisition k).mpr (Or.inr (d.maintenance_subset k hk))
  have hsurvive : ∀ k ∈ d.maintenance, k ∉ disabled := by
    intro k hk
    simp [disabled,hk]
  have hfresh' : c.next ∉ c.retired := by simpa [c,b,haf.2.1,haf.2.2.2.2] using hfresh
  have hkeep : c.next ∉ s.selected.toList := by
    obtain ⟨r,hs,hr,_,_,_⟩ := hc
    have hlt := hi.fresh r hr
    simp only [hs,Option.toList_some,List.mem_cons,List.not_mem_nil,or_false]
    change a.next ≠ r.id
    rw [haf.2.1]
    omega
  obtain ⟨registered,selected,final,hr,hs,ht,_,_,_,_,_,_⟩ :=
    register_select_retire hci hcc hlook hmatch hres hsurvive hfresh' hkeep
  obtain ⟨g',_,_,hreg⟩ := register_local hr
  obtain ⟨_,hsel⟩ := select_local hs
  obtain ⟨hfinal,_⟩ := retire_local ht
  have hbreg : cost registered.enabled ≤ budget := by simpa [hreg,addRoute,c,b] using hab
  have hbsel : cost selected.enabled ≤ budget := by simpa [hsel] using hbreg
  have hbfinal : cost final.enabled ≤ budget := by
    apply Nat.le_trans (hm final.enabled selected.enabled ?_) hbsel
    intro k hk
    rw [hfinal] at hk
    exact (List.mem_filter.mp hk).1
  have hs' : select q registered s.next = some selected := by
    simpa [c,b,haf.2.1] using hs
  have htail : Executes w allow q cost budget a
      [.old (.core (.acquire q.expr d.keys)), .fresh (s.joined.publication.core.acquired.length + 1),
       .old (.core (.adopt 0)), .old (.register 0 d.maintenance), .old (.select s.next),
       .old (.retire disabled s.selected.toList)] final := by
    apply Executes.cons (execute_of_raw (cmd := .old (.core (.acquire q.expr d.keys))) h1 (show cost b.enabled ≤ budget from hab))
    have hf : rawExecute w allow q b (.fresh (s.joined.publication.core.acquired.length + 1)) = some b := by
      simp [rawExecute,b,hlen,haf.1]
    apply Executes.cons (execute_of_raw hf hab)
    apply Executes.cons (execute_of_raw (cmd := .old (.core (.adopt 0))) h2 (show cost c.enabled ≤ budget from hab))
    apply Executes.cons (execute_of_raw (cmd := .old (.register 0 d.maintenance)) hr hbreg)
    apply Executes.cons (execute_of_raw (cmd := .old (.select s.next)) hs' hbsel)
    exact Executes.cons (execute_of_raw (cmd := .old (.retire disabled s.selected.toList)) ht hbfinal) (.nil _)
  have hwhole : Executes w allow q cost budget s (compile q s d) final :=
    executes_append.mpr ⟨a,hen,htail⟩
  exact (run_success_iff.mpr hwhole).1

theorem executes_enable_exact {w allow q cost budget s resources t}
    (h : Executes w allow q cost budget s (List.map Command.enable resources) t) :
    t = enabledAll s resources := by
  induction resources generalizing s with
  | nil => cases h; rfl
  | cons k ks ih =>
    cases h with
    | cons he hr =>
      have hh := (execute_local he).1
      change some (enableState s k) = _ at hh
      cases Option.some.inj hh
      exact ih hr

-- The successful edge establishes the exact next maintenance boundary,
-- including removal of inherited enabled extras outside the new contract.
theorem successful_release {w allow q cost budget s d}
    (hs : (handoff w allow q cost budget s d).ok = true) :
    ∀ k, k ∈ (handoff w allow q cost budget s d).state.enabled ↔ k ∈ d.maintenance := by
  obtain ⟨a,b,c,r,e,f,hen,_,h1,_,h2,hr,he,hf,hend,_⟩ := successful_handoff_protocol hs
  have ha := executes_enable_exact hen
  obtain ⟨j,_,hb⟩ := coreStep_local h1
  obtain ⟨j',_,hc⟩ := coreStep_local h2
  obtain ⟨g,_,_,hreg⟩ := register_local hr
  obtain ⟨_,hsel⟩ := select_local he
  obtain ⟨hfinal,_⟩ := retire_local hf
  intro k
  rw [← hend,hfinal,hsel,hreg,hc,hb,ha]
  simp only [candidate,addRoute]
  simp only [List.mem_filter,enabledAll_members]
  constructor
  · intro h
    by_cases hk : k ∈ d.maintenance
    · exact hk
    · have hn := hk
      have hnot : k ∈ (List.filter (fun k => !d.maintenance.contains k) (s.enabled ++ d.acquisition)) := by
        simp [List.mem_append,hn,h.1]
      have hn' := h.2
      simp [hn] at hn'
      rcases h.1 with hh | hh
      · exact False.elim (hn'.1 hh)
      · exact False.elim (hn'.2 hh)
  · intro hk
    exact ⟨Or.inr (d.maintenance_subset k hk),by simp [hk]⟩

-- Receiving a declared graph edge requires a real maintenance boundary and
-- explicit source/permission/handle premises. Cost completeness is external.
theorem graph_edge_completes {w allow q cost budget s d previous}
    (hi : Invariant w q s) (hc : Coverage q s)
    (hm : SetMonotone cost)
    (boundary : ∀ k, k ∈ s.enabled ↔ k ∈ previous)
    (edge : cost (previous ++ d.acquisition) ≤ budget)
    (hp : ∀ k, k ∈ Paper11.CachedGround.missing s.joined.cache d.keys →
      allow s.joined.cache.receiver.core.epoch k = true)
    (hd : Paper11.CornerValueSupport.partialDecode q.expr d.keys
      (w s.joined.cache.receiver.core.epoch) = some q.value)
    (hfresh : s.next ∉ s.retired) :
    (handoff w allow q cost budget s d).ok = true ∧
    ∀ k, k ∈ (handoff w allow q cost budget s d).state.enabled ↔ k ∈ d.maintenance := by
  have hb : cost (s.enabled ++ d.acquisition) ≤ budget := by
    apply Nat.le_trans (hm _ _ ?_) edge
    intro k hk
    rcases List.mem_append.mp hk with h | h
    · exact List.mem_append_left _ ((boundary k).mp h)
    · exact List.mem_append_right _ h
  have success := qualified_handoff_completes hi hc hm hb hp hd hfresh
  exact ⟨success,successful_release success⟩

-- Finite concatenation of qualified executed edge realizations. Permissions
-- may differ per edge. This is a refinement closure, not a graph planner.
inductive EdgePath (w : World) (q : Target) (cost : List Nat → Nat) (budget : Nat) : State → State → Prop
  | nil (s) : EdgePath w q cost budget s s
  | cons {s t u d allow} : (handoff w allow q cost budget s d).ok = true →
      t = (handoff w allow q cost budget s d).state →
      EdgePath w q cost budget t u → EdgePath w q cost budget s u

theorem edgePath_reachable {w q cost budget s t} (h : EdgePath w q cost budget s t) :
    Reachable w q cost budget s t := by
  induction h with
  | nil => exact .initial
  | cons _ he _ ih =>
    subst he
    exact reachable_trans run_reachable.1 ih

#print axioms successful_release
#print axioms graph_edge_completes
#print axioms edgePath_reachable
#print axioms enable_complete
#print axioms qualified_handoff_completes
end Paper11.CapacityHandoffCompiler
