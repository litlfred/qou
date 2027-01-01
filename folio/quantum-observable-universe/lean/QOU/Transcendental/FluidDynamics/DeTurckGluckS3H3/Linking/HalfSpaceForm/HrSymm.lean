import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `hr_symm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `hr_symm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma hr_symm (x y : Fin 3 → ℝ) : hr y x = hr x y := by unfold hr; congr 1; ring

end QOU.FluidDynamics.H3
