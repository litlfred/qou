import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- The distance of two points. -/
noncomputable def hr (x y : Fin 3 → ℝ) : ℝ := √((x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 - y 2) ^ 2)

/-- The distance of a point to the mirror image of another. -/
noncomputable def hR (x y : Fin 3 → ℝ) : ℝ := √((x 0 - y 0) ^ 2 + (x 1 - y 1) ^ 2 + (x 2 + y 2) ^ 2)

/-- The function of a point `x` and of a point `y` with a velocity `b`. -/
noncomputable def hf (x y b : Fin 3 → ℝ) : ℝ :=
  (hR x y + 2 * x 2) / (hr x y * hR x y * (hR x y + x 2 + y 2)) * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0)

/-- The derivative of `hf` when `x` moves with the velocity `a`. -/
noncomputable def dhf (x y a b : Fin 3 → ℝ) : ℝ :=
  let r := hr x y
  let R := hR x y
  let r' := ((x 0 - y 0) * a 0 + (x 1 - y 1) * a 1 + (x 2 - y 2) * a 2) / r
  let R' := ((x 0 - y 0) * a 0 + (x 1 - y 1) * a 1 + (x 2 + y 2) * a 2) / R
  ((R' + 2 * a 2) * (r * R * (R + x 2 + y 2)) - (R + 2 * x 2) * ((r' * R + r * R') * (R + x 2 + y 2) + r * R * (R' + a 2))) /
      (r * R * (R + x 2 + y 2)) ^ 2 * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0) +
    (R + 2 * x 2) / (r * R * (R + x 2 + y 2)) * (a 1 * b 0 - a 0 * b 1)

end QOU.FluidDynamics.H3
