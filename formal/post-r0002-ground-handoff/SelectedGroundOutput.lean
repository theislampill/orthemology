import SelectedGroundHandoff

/- Collaborator extension: a read-only output consumer for the actual selected
   registration. It does not mutate joined publication or assert human warrant. -/
namespace Paper11.SelectedGroundHandoff.Output
open Paper11.SelectedGroundHandoff
structure Assertion where
  expr : Expr
  epoch : Nat
  value : Nat
  deriving DecidableEq, Repr

def lookupRoute : List Route → Nat → Option Route
  | [], _ => none
  | r :: rs, id => if r.id = id then some r else lookupRoute rs id

def selectedValue (q : Target) (s : State) : Option Assertion := do
  let id ← s.selected
  let r ← lookupRoute s.routes id
  if Operational q s r then
    some ⟨r.ground.expr,r.ground.epoch,r.ground.value⟩
  else none

theorem lookupRoute_sound {rs id r} (h : lookupRoute rs id = some r) : r ∈ rs ∧ r.id = id := by
  induction rs with
  | nil => simp [lookupRoute] at h
  | cons a rs ih =>
    simp only [lookupRoute] at h
    split at h
    · have he := Option.some.inj h
      subst r
      exact ⟨List.mem_cons_self,by assumption⟩
    · have hh := ih h
      exact ⟨List.mem_cons_of_mem _ hh.1,hh.2⟩

theorem lookupRoute_complete {rs : List Route} {r : Route} (hr : r ∈ rs)
    (hu : ∀ a ∈ rs, a.id = r.id → a = r) : lookupRoute rs r.id = some r := by
  induction rs with
  | nil => simp at hr
  | cons a rs ih =>
    by_cases he : a.id = r.id
    · have har := hu a List.mem_cons_self he
      simp [lookupRoute,he,har]
    · have hmem : r ∈ rs := by
        rcases List.mem_cons.mp hr with har | hh
        · subst r; exact False.elim (he rfl)
        · exact hh
      have hrest : ∀ b ∈ rs, b.id = r.id → b = r :=
        fun b hb hid => hu b (List.mem_cons_of_mem _ hb) hid
      simp [lookupRoute,he,ih hmem hrest]

theorem output_local {q s a} (h : selectedValue q s = some a) :
    ∃ id r, s.selected = some id ∧ lookupRoute s.routes id = some r ∧
      Operational q s r ∧ a = ⟨r.ground.expr,r.ground.epoch,r.ground.value⟩ := by
  unfold selectedValue at h
  cases hs : s.selected with
  | none => simp [hs] at h
  | some id =>
    cases hr : lookupRoute s.routes id with
    | none => simp [hs,hr] at h
    | some r =>
      simp [hs,hr] at h
      exact ⟨id,r,rfl,hr,h.1,h.2.symm⟩

-- The finite runtime output is exactly available when selected coverage holds.
theorem output_exists_iff {w q s} (hi : Invariant w q s) :
    (∃ a, selectedValue q s = some a) ↔ Coverage q s := by
  constructor
  · rintro ⟨a,h⟩
    obtain ⟨id,r,hs,hr,ho,_⟩ := output_local h
    have hh := lookupRoute_sound hr
    have hp := (hi.provenance r hh.1).1
    exact ⟨r,by simpa [hh.2] using hs,hh.1,ho,hp,hi.joined.publicationSound.ownedAcquired _ hp⟩
  · rintro ⟨r,hs,hr,ho,_,_⟩
    have hl := lookupRoute_complete hr (fun a ha he => hi.unique a ha r hr he)
    exact ⟨⟨r.ground.expr,r.ground.epoch,r.ground.value⟩,by simp [selectedValue,hs,hl,ho]⟩

-- Scope is read from the stored actual ground, with provenance inherited from
-- the wrapper invariant; no equality test on grounds or value functions occurs.
theorem selected_output_truth_provenance {w q s a} (hi : Invariant w q s)
    (h : selectedValue q s = some a) :
    ∃ r, s.selected = some r.id ∧ r ∈ s.routes ∧
      r.ground ∈ s.joined.publication.core.owned ∧
      r.ground ∈ s.joined.publication.core.acquired ∧
      Paper11.OwnedPublication.Event.acquire r.ground ∈ s.joined.publication.events ∧
      Paper11.OwnedPublication.Event.adopt r.ground ∈ s.joined.publication.events ∧
      r.ground.True w ∧
      a = ⟨r.ground.expr,r.ground.epoch,r.ground.value⟩ ∧
      a.expr = q.expr ∧ a.epoch = q.epoch ∧ a.value = q.value ∧
      a.epoch = s.joined.publication.core.receiver.core.epoch ∧
      (Paper11.Footprint.evaluate a.expr (w a.epoch)).1 = a.value := by
  obtain ⟨id,r,hs,hr,_,rfl⟩ := output_local h
  have hh := lookupRoute_sound hr
  obtain ⟨hown,hacq,hevent,hadopt,htrue,hmatch⟩ := registered_provenance hi hh.1
  exact ⟨r,by simpa [hh.2] using hs,hh.1,hown,hacq,hevent,hadopt,htrue,rfl,
    hmatch.1,hmatch.2.1,hmatch.2.2,hmatch.2.1.trans hi.epoch.symm,htrue.2⟩

-- The selected registration is unambiguous even when several handles copy the
-- same underlying ground: uniqueness is by handle, not evidence independence.
theorem selected_record_unique {w q s a r t} (hi : Invariant w q s)
    (_h : selectedValue q s = some a) (hr : r ∈ s.routes) (ht : t ∈ s.routes)
    (hsr : s.selected = some r.id) (hst : s.selected = some t.id) : r = t :=
  hi.unique r hr t ht (Option.some.inj (hsr.symm.trans hst))

#print axioms selectedValue
#print axioms output_exists_iff
#print axioms selected_output_truth_provenance
#print axioms selected_record_unique
end Paper11.SelectedGroundHandoff.Output
