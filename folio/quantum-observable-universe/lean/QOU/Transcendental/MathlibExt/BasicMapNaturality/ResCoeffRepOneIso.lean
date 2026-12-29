import QOU.Transcendental.MathlibExt.BasicMapNaturality.CoeffMapOneApply

/-!
# Restriction maps and the classes of basic forms, step 3 of 8: `res_coeffRepOneIso`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.res_coeffRepOneIso`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

section Coefficients

variable {Γ Γ' A F : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAddCommGroup F]
  [NormedSpace ℝ F] (f : Γ →* Aˣ) (f' : Γ' →* Aˣ) {α : Γ' →* Γ} {g : Aˣ}

theorem res_coeffRepOneIso (h : ∀ γ, g * f (α γ) = f' γ * g) :
    (Rep.resFunctor α).map (coeffRepOneIso (F := F) f).hom ≫ groupCohomology.trivialRes ℝ α F =
      SmoothAction.coeffMap (1 : Aˣ →* (F →L[ℝ] F)) h ≫ (coeffRepOneIso f').hom := by
  refine Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun (v : F) => ?_))
  exact (coeffRepOneIso_hom_apply f v).trans ((congrArg (coeffRepOneIso f').hom.hom
    (coeffMap_one_apply f f' h v)).trans (coeffRepOneIso_hom_apply f' v)).symm

end Coefficients

end MathlibExt.HermitianSquares
