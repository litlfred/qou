import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Defs

/-!
# The angular form of `ℝ⁴`: `dot4_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `dot4_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

lemma dot4_eq (a b : E4) : dot4 a b = inner ℝ a b := by
  simp [dot4, PiLp.inner_apply, Fin.sum_univ_four, mul_comm]

end QOU.FluidDynamics.S3
