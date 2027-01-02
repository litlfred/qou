import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `comp_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `comp_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma comp_mul (y z : S3) : comp y.v (y * z).v = im z := by
  have e := sum_sq y.norm_v
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [mul_v, qm, comp, im]
  · linear_combination z.v 1 * e
  · linear_combination z.v 2 * e
  · linear_combination z.v 3 * e

end QOU.FluidDynamics.S3
