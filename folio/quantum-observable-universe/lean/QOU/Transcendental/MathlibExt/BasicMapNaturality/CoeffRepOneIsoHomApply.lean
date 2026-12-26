import QOU.Transcendental.MathlibExt.BasicInvariants

/-!
# Restriction maps and the classes of basic forms, step 1 of 8: `coeffRepOneIso_hom_apply`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.coeffRepOneIso_hom_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

section Coefficients

variable {Γ Γ' A F : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAddCommGroup F]
  [NormedSpace ℝ F] (f : Γ →* Aˣ) (f' : Γ' →* Aˣ) {α : Γ' →* Γ} {g : Aˣ}

theorem coeffRepOneIso_hom_apply (v : F) : (coeffRepOneIso (F := F) f).hom.hom.hom v = v := rfl

end Coefficients

end MathlibExt.HermitianSquares
