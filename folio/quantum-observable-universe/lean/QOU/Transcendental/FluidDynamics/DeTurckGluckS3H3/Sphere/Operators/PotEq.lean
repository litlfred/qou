import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `pot_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `pot_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The potential. -/
lemma pot_eq (V : S3 → T3) (y : S3) : pot V y = -(1 / (4 * π ^ 2)) * ∫ z, (re z * kJ (re z)) * div V (y * z) ∂vol := by
  rw [pot, ← integral_mul_left_eq_self _ y, ← integral_const_mul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, re_eq_cos, kJ_cos a0 a1, cot_eq_cos_div_sin]
  ring

end S3

end QOU.FluidDynamics
