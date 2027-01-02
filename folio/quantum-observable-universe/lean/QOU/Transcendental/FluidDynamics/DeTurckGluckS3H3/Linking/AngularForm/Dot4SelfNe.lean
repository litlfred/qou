import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Dot4Eq

/-!
# The angular form of `ℝ⁴`: `dot4_self_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `dot4_self_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma dot4_self_ne {z : E4} (h : z ≠ 0) : dot4 z z ≠ 0 := by
  rw [dot4_eq]; exact inner_self_ne_zero.2 h

end QOU.FluidDynamics.S3
