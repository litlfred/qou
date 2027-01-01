import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm.HrSq

/-!
# The linking integral in hyperbolic 3-space: the difference to Gauss's integrand: `hr_pos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm`.

Archimedean step: T3 `hr_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

lemma hr_pos {x y : Fin 3 → ℝ} (h : x ≠ y) : 0 < hr x y := by
  refine lt_of_le_of_ne (sqrt_nonneg _) fun e => h ?_
  have h1 := hr_sq x y
  rw [← e] at h1
  have a0 : x 0 - y 0 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  have a1 : x 1 - y 1 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  have a2 : x 2 - y 2 = 0 := by nlinarith [sq_nonneg (x 0 - y 0), sq_nonneg (x 1 - y 1), sq_nonneg (x 2 - y 2)]
  ext i
  fin_cases i
  · exact sub_eq_zero.1 a0
  · exact sub_eq_zero.1 a1
  · exact sub_eq_zero.1 a2

end QOU.FluidDynamics.H3
