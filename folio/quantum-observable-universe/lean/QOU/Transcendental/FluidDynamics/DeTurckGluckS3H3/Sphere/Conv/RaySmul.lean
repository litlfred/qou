import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.VNe

/-!
# Convolutions on the 3-sphere: `ray_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `ray_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma ray_smul {r : ℝ} (hr : 0 < r) (x : S3) : ray (r • x.v) = x := by
  rw [ray, dif_neg (smul_ne_zero hr.ne' x.v_ne_zero)]
  refine S3.ext ?_
  change ‖r • x.v‖⁻¹ • r • x.v = x.v
  rw [norm_smul, x.norm_v, mul_one, Real.norm_of_nonneg hr.le, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]

end QOU.FluidDynamics.S3
