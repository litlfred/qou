import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.IsReeb

/-!
# Perturbed, step 7 of 9: `sq_add`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 sq_add
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

/-- The point of the sphere with coordinates `Z` and `e = exp(iθ)`. -/
def lift (θ : ℝ) (Z : ℂ) : E := (Z * cexp (θ * I), (√(1 - normSq Z) : ℝ) * cexp (θ * I))

theorem sq_add {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) : normSq Z + √(1 - normSq Z) ^ 2 = 1 := by
  rw [Real.sq_sqrt (pos_of_le h).le]; ring

end Perturbation

end MathlibExt.ReebSphere

end
