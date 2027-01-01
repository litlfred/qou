import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs

/-!
# Convolutions on the 3-sphere: `eq_smul_ray`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `eq_smul_ray`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma eq_smul_ray {x : E4} (hx : x ≠ 0) : x = ‖x‖ • (ray x).v := by
  rw [ray, dif_neg hx]
  change x = ‖x‖ • ‖x‖⁻¹ • x
  rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 hx), one_smul]

end QOU.FluidDynamics.S3
