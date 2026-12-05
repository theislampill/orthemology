import SelectedGroundOutput

/- Collaborator proof extension of PRINCIPAL_CERTIFIED_OUTPUT_BRIDGE.md.
   Authentic code reachability is stronger than an arbitrary semantic invariant. -/
namespace Paper11.SelectedGroundHandoff.Certification
open Paper11.SelectedGroundHandoff
open Paper11.SelectedGroundHandoff.Output

def Certified (g : Ground) : Prop :=
  Paper11.CornerValueSupport.partialDecode g.expr g.support g.vals = some g.value

def UniformSupport (g : Ground) : Prop :=
  ∀ v : Paper11.Footprint.World,
    Paper11.CornerValueSupport.Matches g.support g.vals v →
    (Paper11.Footprint.evaluate g.expr v).1 = g.value

theorem certified_uniform {g : Ground} (hc : Certified g) : UniformSupport g :=
  Paper11.CornerValueSupport.partialDecode_sound g.expr g.support g.vals g.value hc

theorem derive_certified {s e S g} (h : Paper11.PartialGroundBridge.derive s e S = some g) : Certified g := by
  unfold Paper11.PartialGroundBridge.derive at h
  split at h
  · cases hn : Paper11.CornerValueSupport.partialDecode e S (Paper11.PartialGroundBridge.values s) with
    | none => simp [hn] at h
    | some n =>
      simp [hn] at h
      subst g
      exact hn
  · contradiction

def AcquiredCertified (s : Paper11.JoinedCachedPublication.State) : Prop :=
  ∀ g ∈ s.publication.core.acquired, Certified g

theorem joined_execute_certified {w allow s t cmd} (hs : AcquiredCertified s)
    (he : Paper11.JoinedCachedPublication.execute w allow s cmd = some t) : AcquiredCertified t := by
  cases cmd with
  | fresh e S =>
    obtain ⟨d,out,_,rfl,_,hd⟩ := Paper11.JoinedCachedPublication.acquire_local he
    cases out with
    | none => exact hs
    | some g =>
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact derive_certified hd
      · exact hs x hx
  | adopt i =>
    obtain ⟨p,hp,rfl⟩ := Paper11.JoinedCachedPublication.adopt_local he
    obtain ⟨g,_,rfl⟩ := Paper11.OwnedPublication.adopt_local hp
    exact hs
  | publish i =>
    obtain ⟨p,hp,rfl⟩ := Paper11.JoinedCachedPublication.publish_local he
    obtain ⟨g,_,_,rfl⟩ := Paper11.OwnedPublication.publish_shape hp
    exact hs
  | advance n =>
    have hh := (Paper11.JoinedCachedPublication.advance_strict_clear_history he).2.2.2.1
    intro g hg
    exact hs g (hh ▸ hg)

theorem joined_reachable_certified {w legacy s}
    (hr : Paper11.JoinedCachedPublication.Reachable w legacy s) : AcquiredCertified s := by
  induction hr with
  | initial => intro g hg; cases hg
  | step _ he ih => exact joined_execute_certified ih he

theorem joined_owned_certified {w legacy s}
    (hr : Paper11.JoinedCachedPublication.Reachable w legacy s)
    {g} (hg : g ∈ s.publication.core.owned) : Certified g :=
  joined_reachable_certified hr g
    ((Paper11.JoinedCachedPublication.reachable_invariant hr).publicationSound.ownedAcquired g hg)

-- Metadata operations are read-only on joined; the two core operations are its
-- exact acquisition/adoption transitions. No semantic membership flag is used.
theorem wrapper_projects_joined {w q legacy base s}
    (hb : Paper11.JoinedCachedPublication.Reachable w legacy base.joined)
    (hr : Reachable w q base s) : Paper11.JoinedCachedPublication.Reachable w legacy s.joined := by
  induction hr with
  | initial => exact hb
  | @step s t cmd allow _ he ih =>
    cases cmd with
    | core cmd =>
      obtain ⟨j,hj,rfl⟩ := coreStep_local he
      cases cmd with
      | acquire e S => exact .step (cmd := .fresh e S) ih hj
      | adopt i => exact .step (cmd := .adopt i) (allow := allow) ih hj
    | register i resources =>
      obtain ⟨g,_,_,rfl⟩ := register_local he
      exact ih
    | select id =>
      obtain ⟨_,rfl⟩ := select_local he
      exact ih
    | retire resources routes =>
      obtain ⟨rfl,_⟩ := retire_local he
      exact ih

-- The general invariant-only output theorem remains separate. Certification
-- requires the additional authentic joined-origin premise and wrapper closure.
theorem selected_output_certificate {w q legacy base s a}
    (hi : Invariant w q base)
    (hb : Paper11.JoinedCachedPublication.Reachable w legacy base.joined)
    (hr : Reachable w q base s) (ho : selectedValue q s = some a) :
    ∃ r, s.selected = some r.id ∧ r ∈ s.routes ∧
      r.ground ∈ s.joined.publication.core.owned ∧
      r.ground ∈ s.joined.publication.core.acquired ∧ r.ground.True w ∧
      Certified r.ground ∧ UniformSupport r.ground ∧
      a = ⟨r.ground.expr,r.ground.epoch,r.ground.value⟩ ∧
      a.expr = q.expr ∧ a.epoch = q.epoch ∧ a.value = q.value ∧
      a.epoch = s.joined.publication.core.receiver.core.epoch ∧
      (Paper11.Footprint.evaluate a.expr (w a.epoch)).1 = a.value := by
  obtain ⟨r,hs,hm,hown,hacq,_,_,ht,ha,he,hep,hv,hcur,htrue⟩ :=
    selected_output_truth_provenance (reachable_invariant hi hr) ho
  have hcert := joined_owned_certified (wrapper_projects_joined hb hr) hown
  exact ⟨r,hs,hm,hown,hacq,ht,hcert,certified_uniform hcert,ha,he,hep,hv,hcur,htrue⟩

namespace Controls
def constantSeven : World := fun _ _ => 7
def forged : Ground := ⟨.read 1,0,[],fun _ => 0,7⟩
theorem forged_true : forged.True constantSeven := by
  constructor
  · intro k hk; cases hk
  · rfl

theorem forged_uncertified : ¬ Certified forged := by unfold Certified; decide

theorem forged_not_uniform : ¬ UniformSupport forged := by
  intro h
  have hz := h (fun _ => 0) (by intro k hk; cases hk)
  change 0 = 7 at hz
  contradiction

theorem forged_not_authentically_acquired {legacy s}
    (hr : Paper11.JoinedCachedPublication.Reachable constantSeven legacy s) :
    forged ∉ s.publication.core.acquired := by
  intro hm
  exact forged_uncertified (joined_reachable_certified hr forged hm)
end Controls

#print axioms derive_certified
#print axioms joined_reachable_certified
#print axioms joined_owned_certified
#print axioms certified_uniform
#print axioms wrapper_projects_joined
#print axioms selected_output_certificate
#print axioms Controls.forged_true
#print axioms Controls.forged_uncertified
#print axioms Controls.forged_not_uniform
#print axioms Controls.forged_not_authentically_acquired
end Paper11.SelectedGroundHandoff.Certification
