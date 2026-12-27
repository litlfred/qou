import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.DevelopedSpace

/-!
# Tiles with a common point are glued there

If the developing map of a family of tiles is injective, two tiles with a common point are related at this point.

Archimedean step: T3 rel_of_devMap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Archimedean.IdealPoincareGlobalStep

/-- **Two tiles that contain a point are glued there**, if the developing map is injective. -/
theorem rel_of_devMap {X J : Type*} {τ : J → Set X} {R : X → J → J → Prop} (hR : ∀ y, Equivalence (R y))
    (hinj : Function.Injective (devMap τ R)) {y : X} {j j' : J} (hj : y ∈ τ j) (hj' : y ∈ τ j') : R y j j' := by
  have e : (Quotient.mk _ ⟨(j, y), hj⟩ : Developed τ R) = Quotient.mk _ ⟨(j', y), hj'⟩ := hinj rfl
  have key : ∀ a b, Relation.EqvGen (tileRel τ R) a b → a.1.2 = b.1.2 ∧ R a.1.2 a.1.1 b.1.1 := by
    intro a b hab
    induction hab with
    | rel a b h => exact h
    | refl a => exact ⟨rfl, (hR _).refl _⟩
    | symm a b _ ih => exact ⟨ih.1.symm, ih.1 ▸ (hR _).symm ih.2⟩
    | trans a b c _ _ ih₁ ih₂ => exact ⟨ih₁.1.trans ih₂.1, (hR _).trans ih₁.2 (by rw [ih₁.1]; exact ih₂.2)⟩
  exact (key _ _ (Quotient.exact e)).2

end QOU.HyperbolicVolume.Angled
