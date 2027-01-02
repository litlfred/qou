import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `left_first`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `left_first`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The first integral of `leftBS`. -/
lemma left_first (V : S3 → T3) (y : S3) :
    ∫ x, cross (V x) (deriv (fun α => -(1 / (4 * π ^ 2)) * (π - α) * cot α) (dist x y) • gradDist x y) ∂vol =
      (1 / (4 * π ^ 2)) • ∫ z, kQ (re z) • cross (im z) (V (y * z)) ∂vol := by
  rw [← integral_mul_left_eq_self _ y, ← integral_smul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  have a0 := dist_pos.2 h1
  have a1 := dist_lt_pi h
  rw [dist_mul, smul_gradDist y h (q := 1 / (4 * π ^ 2) * kQ (re z)) (by rw [deriv_phi0 a0 a1, re_eq_cos]) h1]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.neg_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end S3

end QOU.FluidDynamics
