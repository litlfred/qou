import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `dot4_v`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `dot4_v`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The point of the curve on the sphere. -/
lemma dot4_v (x : S3) : dot4 x.v x.v = 1 := by rw [dot4_eq, real_inner_self_eq_norm_sq, x.norm_v, one_pow]

end QOU.FluidDynamics.S3
