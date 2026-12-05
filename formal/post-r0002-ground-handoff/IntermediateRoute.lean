import CapacityCompletion
import SelectedOutputControls

namespace Paper11.CapacityHandoffCompiler.IntermediateRoute
open Paper11.SelectedGroundHandoff
open Paper11.SelectedGroundHandoff.Certification
open Paper11.SelectedGroundHandoff.Output
open Paper11.JoinedCachedPublication.Controls (w deny sum12 legacy s4)
open Paper11.SelectedGroundHandoff.Controls (target)

-- The declared finite resource universe has five unit-cost resources. Cost is
-- membership based: duplicates/order do not matter. Identifiers outside this
-- declared universe are not charged; none occur in this example or its edges.
def charge (resources : List Nat) (k : Nat) : Nat := if k ∈ resources then 1 else 0
def cost (resources : List Nat) : Nat :=
  charge resources 10 + charge resources 11 + charge resources 30 +
    charge resources 40 + charge resources 41

theorem charge_mono {xs ys : List Nat} (h : ∀ k ∈ xs, k ∈ ys) (k : Nat) :
    charge xs k ≤ charge ys k := by
  by_cases hx : k ∈ xs
  · simp [charge,hx,h k hx]
  · simp [charge,hx]

theorem cost_setMonotone : SetMonotone cost := by
  intro xs ys h
  have h10 := charge_mono h 10
  have h11 := charge_mono h 11
  have h30 := charge_mono h 30
  have h40 := charge_mono h 40
  have h41 := charge_mono h 41
  unfold cost
  omega

def initial : State := initialise s4 [10,11]
def registered : State := (register target initial 0 [10,11]).getD initial
def source : State := (select target registered 0).getD initial

theorem registration_exec : register target initial 0 [10,11] = some registered := rfl
theorem selection_exec : select target registered 0 = some source := rfl

theorem initial_invariant : Invariant w target initial :=
  Paper11.SelectedGroundHandoff.initial_invariant
    (Paper11.JoinedCachedPublication.reachable_invariant Paper11.JoinedCachedPublication.Controls.s4_reachable) rfl

theorem source_invariant : Invariant w target source :=
  select_invariant (register_invariant initial_invariant registration_exec) selection_exec

theorem source_coverage : Coverage target source :=
  select_coverage (register_invariant initial_invariant registration_exec) selection_exec

theorem source_authentic : Paper11.JoinedCachedPublication.Reachable w legacy source.joined := by
  have hr : Paper11.SelectedGroundHandoff.Reachable w target initial source :=
    .step (allow := deny) (cmd := .select 0)
      (.step (allow := deny) (cmd := .register 0 [10,11]) .initial registration_exec) selection_exec
  exact wrapper_projects_joined Paper11.JoinedCachedPublication.Controls.s4_reachable hr

def bridge : Descriptor := ⟨[30],[30],[1,2],by simp⟩
def destination : Descriptor := ⟨[40,41],[40,41],[1,2],by simp⟩
def direct := handoff w deny target cost 3 source destination
def first := handoff w deny target cost 3 source bridge
def second := handoff w deny target cost 3 first.state destination
def expected : Assertion := ⟨sum12,0,18⟩

theorem direct_needs_four_and_refuses :
    cost (source.enabled ++ destination.acquisition) = 4 ∧ direct.ok = false ∧
    direct.trace.map (fun s => cost s.enabled) = [3] ∧
    direct.state.enabled = [40,10,11] ∧
    direct.state.joined = source.joined ∧
    selectedValue target direct.state = some expected := ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem bridge_edges_fit :
    cost ([10,11] ++ bridge.acquisition) = 3 ∧
    cost (bridge.maintenance ++ destination.acquisition) = 3 ∧
    first.ok = true ∧ second.ok = true ∧
    first.state.enabled = [30] ∧ second.state.enabled = [41,40] :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem exact_successful_prefix_costs :
    first.trace.map (fun s => cost s.enabled) = [3,3,3,3,3,3,1] ∧
    second.trace.map (fun s => cost s.enabled) = [2,3,3,3,3,3,3,2] := ⟨rfl,rfl⟩

theorem zero_reads_but_two_fresh_protocols :
    Paper11.CachedGround.missing source.joined.cache bridge.keys = [] ∧
    Paper11.CachedGround.missing first.state.joined.cache destination.keys = [] ∧
    second.state.joined.publication.core.acquired.length = source.joined.publication.core.acquired.length + 2 ∧
    second.state.joined.publication.core.owned.length = source.joined.publication.core.owned.length + 2 ∧
    second.state.joined.publication.events.length = source.joined.publication.events.length + 4 ∧
    first.state.selected = some 1 ∧ second.state.selected = some 2 ∧
    second.state.retired = [1,0] ∧
    selectedValue target second.state = some expected := ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem first_invariant : Invariant w target first.state :=
  reachable_invariant source_invariant run_reachable.1

theorem first_coverage : Coverage target first.state :=
  reachable_coverage source_invariant source_coverage run_reachable.1

theorem first_authentic : Paper11.JoinedCachedPublication.Reachable w legacy first.state.joined :=
  reachable_joined source_authentic run_reachable.1

-- Both finite edges instantiate the generic graph-to-execution theorem. The
-- permission premises are vacuous because the actual cache missing lists are empty.
theorem first_generic_edge :
    first.ok = true ∧ ∀ k, k ∈ first.state.enabled ↔ k ∈ bridge.maintenance := by
  apply graph_edge_completes (previous := [10,11]) source_invariant source_coverage cost_setMonotone
  · intro k; rfl
  · decide
  · intro k hk; change k ∈ ([] : List Nat) at hk; cases hk
  · rfl
  · decide

theorem second_generic_edge :
    second.ok = true ∧ ∀ k, k ∈ second.state.enabled ↔ k ∈ destination.maintenance := by
  apply graph_edge_completes (previous := [30]) first_invariant first_coverage cost_setMonotone
  · intro k; rfl
  · decide
  · intro k hk; change k ∈ ([] : List Nat) at hk; cases hk
  · rfl
  · decide

theorem actual_two_edge_path : EdgePath w target cost 3 source second.state :=
  .cons first_generic_edge.1 rfl (.cons second_generic_edge.1 rfl (.nil _))

theorem final_authentic : Paper11.JoinedCachedPublication.Reachable w legacy second.state.joined :=
  reachable_joined source_authentic (edgePath_reachable actual_two_edge_path)

def CertifiedOutput18 (s : State) : Prop :=
  ∃ a r, selectedValue target s = some a ∧ r ∈ s.routes ∧
    r.ground.True w ∧ Certified r.ground ∧ UniformSupport r.ground ∧
    a.expr = sum12 ∧ a.epoch = 0 ∧ a.value = 18

theorem all_successful_prefixes_certified {s : State}
    (hs : s ∈ first.trace ++ second.trace) : cost s.enabled ≤ 3 ∧ CertifiedOutput18 s := by
  rcases List.mem_append.mp hs with h | h
  · have hp := prefix_assurance source_invariant source_coverage (by decide : cost source.enabled ≤ 3)
      source_authentic (Or.inr h)
    obtain ⟨a,r,ha,hr,ht,hc,hu,he,hep,hv,_⟩ := hp.2.2.2.2.2
    exact ⟨hp.2.2.1,a,r,ha,hr,ht,hc,hu,he,hep,hv⟩
  · have hp := prefix_assurance first_invariant first_coverage (by decide : cost first.state.enabled ≤ 3)
      first_authentic (Or.inr h)
    obtain ⟨a,r,ha,hr,ht,hc,hu,he,hep,hv,_⟩ := hp.2.2.2.2.2
    exact ⟨hp.2.2.1,a,r,ha,hr,ht,hc,hu,he,hep,hv⟩

#eval (direct.ok,first.ok,second.ok)
#eval (first.trace.map (fun s => cost s.enabled),second.trace.map (fun s => cost s.enabled))
#eval (selectedValue target direct.state,selectedValue target first.state,selectedValue target second.state)
#print axioms cost_setMonotone
#print axioms direct_needs_four_and_refuses
#print axioms exact_successful_prefix_costs
#print axioms zero_reads_but_two_fresh_protocols
#print axioms first_generic_edge
#print axioms second_generic_edge
#print axioms actual_two_edge_path
#print axioms final_authentic
#print axioms all_successful_prefixes_certified
end Paper11.CapacityHandoffCompiler.IntermediateRoute
