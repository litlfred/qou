import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavart
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv

/-!
# The kernels of the Biot–Savart integrals as functions on the group: `comp_frame_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate`.

Archimedean step: T2 `comp_frame_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma comp_frame_mul (y z : S3) (v : T3) : comp y.v (frame (y * z).v v) = re z • v + cross (im z) v := by
  have e := sum_sq y.norm_v
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [mul_v, qm, comp, im, re, frame, cross_eq]
  · linear_combination (z.v 0 * v 0 + z.v 2 * v 2 - z.v 3 * v 1) * e
  · linear_combination (z.v 0 * v 1 + z.v 3 * v 0 - z.v 1 * v 2) * e
  · linear_combination (z.v 0 * v 2 + z.v 1 * v 1 - z.v 2 * v 0) * e

end QOU.FluidDynamics.S3
