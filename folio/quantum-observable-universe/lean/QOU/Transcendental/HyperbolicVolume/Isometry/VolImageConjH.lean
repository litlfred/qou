import QOU.Transcendental.HyperbolicVolume.Isometry.ConjHEqLinH

/-!
# The isometries of H³: `vol_image_conjH`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `vol_image_conjH`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The reflection preserves volume. -/
theorem vol_image_conjH (S : Set H3) : H3.vol (conjH '' S) = H3.vol S := by
  rw [show conjH = linH Complex.conjAe.toLinearEquiv one_pos from funext conjH_eq_linH]
  refine vol_image_linH _ _ ?_ S
  have : LinearMap.det (Complex.conjAe.toLinearEquiv : ℂ →ₗ[ℝ] ℂ) = -1 := Complex.det_conjAe
  rw [this]; norm_num

end QOU.HyperbolicVolume
