import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate.Defs

/-!
# The Biot–Savart integral in hyperbolic space as a convolution: `axis_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Translate`.

Archimedean step: T2 `axis_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma axis_mul (y x : H3) : axis (y * x) y = y.t • ax x := by
  have r0 := re_eq x
  have r1 := im_eq x
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [axis, ax, pos', mul_z, mul_t, e, r0, r1]
  ring

end QOU.FluidDynamics.H3
