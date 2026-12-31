import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.DotLApply

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `left_third`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `left_third`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The third integral of `leftBS`. -/
lemma left_third (V : S3 → T3) (y : S3) :
    ∫ x, inner ℝ (V x) (deriv (fun α => -(1 / (16 * π ^ 2)) * α * (2 * π - α)) (dist x y) • gradDist x y) ∂vol =
      1 / (8 * π ^ 2) * conv (dotL kJ) V y := by
  rw [← integral_mul_left_eq_self _ y, conv, ← integral_const_mul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, smul_gradDist y h (q := -(1 / (8 * π ^ 2) * kJ (re z))) (by rw [deriv_phi1 a0 a1, re_eq_cos]; ring) h1, dotL_apply,
    inner_neg_right, inner_smul_right, real_inner_comm]
  ring

end S3

end QOU.FluidDynamics
