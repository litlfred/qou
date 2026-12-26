import QOU.Transcendental.MathlibExt.BasicMapNaturality.CoeffRepOneIsoHomApply

/-!
# Restriction maps and the classes of basic forms, step 2 of 8: `coeffMap_one_apply`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.coeffMap_one_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

section Coefficients

variable {Γ Γ' A F : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAddCommGroup F]
  [NormedSpace ℝ F] (f : Γ →* Aˣ) (f' : Γ' →* Aˣ) {α : Γ' →* Γ} {g : Aˣ}

theorem coeffMap_one_apply (h : ∀ γ, g * f (α γ) = f' γ * g) (v : F) :
    (SmoothAction.coeffMap (1 : Aˣ →* (F →L[ℝ] F)) h).hom.hom v = v := rfl

end Coefficients

end MathlibExt.HermitianSquares
