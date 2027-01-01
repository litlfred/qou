import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `hR_pos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `hR_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma hR_pos {x y : Fin 3 → ℝ} (hx : 0 < x 2) (hy : 0 < y 2) : 0 < hR x y := sqrt_pos.2 (by positivity)

end QOU.FluidDynamics.H3
