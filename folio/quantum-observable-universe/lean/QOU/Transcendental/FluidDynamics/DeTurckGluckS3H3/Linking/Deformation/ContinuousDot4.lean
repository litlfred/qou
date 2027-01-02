import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `continuous_dot4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `continuous_dot4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

lemma continuous_dot4 : Continuous fun q : E4 × E4 => dot4 q.1 q.2 := by unfold dot4; fun_prop

end QOU.FluidDynamics.S3
