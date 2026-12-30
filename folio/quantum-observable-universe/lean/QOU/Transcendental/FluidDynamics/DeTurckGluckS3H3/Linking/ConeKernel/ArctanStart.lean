import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Defs

/-!
# The kernels of the linking integrals as integrals over a segment: `arctan_start`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `arctan_start`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

lemma arctan_start {α : ℝ} (h0 : 0 < α) (h1 : α < π) : arctan ((0 - (1 - 0) * cos α) / ((1 - 0) * sin α)) = α - π / 2 := by
  have e : (0 - (1 - 0) * cos α) / ((1 - 0) * sin α) = tan (α - π / 2) := by
    rw [tan_eq_sin_div_cos, sin_sub_pi_div_two, cos_sub_pi_div_two, sub_zero, one_mul, one_mul, zero_sub]
  rw [e, arctan_tan (by linarith) (by linarith)]

end QOU.FluidDynamics.S3
