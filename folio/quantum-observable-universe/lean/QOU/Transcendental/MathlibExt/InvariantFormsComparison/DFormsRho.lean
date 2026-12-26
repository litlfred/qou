import QOU.Transcendental.MathlibExt.InvariantFormsComparison.ExistsConstEq

/-!
# Group cohomology as the cohomology of invariant forms, step 6 of 8: `d_formsρ`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.SmoothAction.d_formsρ`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : Γ →* (F →L[ℝ] F))

/-- The representation on `F` underlying a homomorphism to continuous linear maps. -/
noncomputable abbrev coeffRep : Rep ℝ Γ :=
  Rep.of ((ContinuousLinearMap.toLinearMapRingHom : (F →L[ℝ] F) →+* _).toMonoidHom.comp σ)

namespace SmoothAction

theorem d_formsρ {n : ℕ} (g : Γ) (η : smoothForms F U n) :
    d (A.formsρ σ n g η) = A.formsρ σ (n + 1) g (d η) :=
  (d_postcomp _ _).trans (congrArg _ (d_pull (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹) η))

end SmoothAction

end MathlibExt.SmoothForms
