import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Defs

/-!
# The angular form of `ℝ⁴`: `dot4_mul_det4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `dot4_mul_det4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

/-- `|z|² det(a, b, c, d)` in terms of the inner products with `z`. -/
lemma dot4_mul_det4 (z a b c d : E4) :
    dot4 z z * det4 a b c d = dot4 z a * det4 z b c d - dot4 z b * det4 z a c d + dot4 z c * det4 z a b d - dot4 z d * det4 z a b c := by
  unfold det4 dot4; ring

end QOU.FluidDynamics.S3
