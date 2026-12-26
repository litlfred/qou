import QOU.Transcendental.MathlibExt.InvariantFormsComparison.DFormsRho

/-!
# Group cohomology as the cohomology of invariant forms, step 7 of 8: `formsρ_const`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.SmoothAction.formsρ_const`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : Γ →* (F →L[ℝ] F))

namespace SmoothAction

theorem formsρ_const (g : Γ) (v : F) : A.formsρ σ 0 g (const U v) = const U (σ g v) := by
  refine ext fun x hx => ?_
  rw [A.formsρ_apply σ g _ hx, const_apply _ (A.mapsTo g⁻¹ hx), const_apply _ hx]
  rfl

end SmoothAction

end MathlibExt.SmoothForms
