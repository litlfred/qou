import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `hr_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `hr_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma hr_sq (x y : Fin 3 → ℝ) : hr x y ^ 2 = (x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2 := sq_sqrt (by positivity)

end QOU.FluidDynamics.H3
