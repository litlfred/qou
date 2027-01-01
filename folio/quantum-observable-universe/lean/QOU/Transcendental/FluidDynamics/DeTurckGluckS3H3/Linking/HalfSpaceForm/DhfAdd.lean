import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrSymm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflSymm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HReflPos

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `dhf_add`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `dhf_add`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

/-- **The sum of the two derivatives** is the difference of Gauss's integrand and the integrand in hyperbolic space, in coordinates. -/
lemma dhf_add {x y : Fin 3 → ℝ} (h : x ≠ y) (hx : 0 < x 2) (hy : 0 < y 2) (a b : Fin 3 → ℝ) :
    dhf x y a b + dhf y x b a =
      (hr x y ^ 2 + hR x y ^ 2) / (hr x y ^ 3 * hR x y ^ 3) *
        (((y 0 - x 0) * a 0 + (y 1 - x 1) * a 1) * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0) +
          ((y 0 - x 0) * b 0 + (y 1 - x 1) * b 1) * ((y 0 - x 0) * a 1 - (y 1 - x 1) * a 0) +
          (y 2 ^ 2 - x 2 ^ 2) * (a 0 * b 1 - a 1 * b 0) + 2 * y 2 * (b 2 * ((y 0 - x 0) * a 1 - (y 1 - x 1) * a 0)) -
          2 * x 2 * (a 2 * ((y 0 - x 0) * b 1 - (y 1 - x 1) * b 0))) +
      ((x 0 - y 0) * (a 1 * b 2 - a 2 * b 1) + (x 1 - y 1) * (a 2 * b 0 - a 0 * b 2) + (x 2 - y 2) * (a 0 * b 1 - a 1 * b 0)) /
        hr x y ^ 3 := by
  have p1 := (hr_pos h).ne'
  have p2 := (hR_pos hx hy).ne'
  have p3 : hR x y + x 2 + y 2 ≠ 0 := by have := hR_pos hx hy; positivity
  have p4 : hR x y + y 2 + x 2 ≠ 0 := by rw [add_right_comm]; exact p3
  have e1 : hR x y ^ 2 = hr x y ^ 2 + 4 * x 2 * y 2 := by rw [hr_sq, hR_sq]; ring
  have e2 : (y 0 - x 0) ^ 2 + (y 1 - x 1) ^ 2 = hr x y ^ 2 - (x 2 - y 2) ^ 2 := by rw [hr_sq]; ring
  simp only [dhf, hr_symm x y, hR_symm x y]
  generalize hr x y = r at *
  generalize hR x y = R at *
  generalize x 2 = h at *
  generalize y 2 = k at *
  rw [show x 0 - y 0 = -(y 0 - x 0) by ring, show x 1 - y 1 = -(y 1 - x 1) by ring]
  generalize y 0 - x 0 = w at *
  generalize y 1 - x 1 = v at *
  rw [show R + k + h = R + h + k by ring] at *
  field_simp
  linear_combination ((R + h + k) * R ^ 2 * (b 2 * (w * a 1 - v * a 0) - a 2 * (w * b 1 - v * b 0)) -
      (h - k) * (R ^ 3 + R ^ 2 * (h + k) + 2 * R * r ^ 2 + (h + k) * r ^ 2) * (a 0 * b 1 - a 1 * b 0)) * e1 +
    (h - k) * (R ^ 3 + R ^ 2 * (h + k) + 2 * R * r ^ 2 + (h + k) * r ^ 2) * (a 0 * b 1 - a 1 * b 0) * e2

end QOU.FluidDynamics.H3
