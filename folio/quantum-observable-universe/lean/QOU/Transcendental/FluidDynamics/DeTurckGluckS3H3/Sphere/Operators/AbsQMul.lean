import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `abs_Q_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `abs_Q_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma abs_Q_mul {z : S3} (h1 : z ≠ 1) (h : z ≠ opp) : |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 ≤ π + 1 := by
  have a := Q_mul h1
  have b := one_le_J h1
  have c := J_mul h1 h
  have d := norm_im_le z
  have e := re_le z
  have f := neg_one_le_re z
  have g := norm_nonneg (im z)
  have k : |kQ (re z)| * ‖im z‖ ^ 2 = kJ (re z) + re z := by
    rw [← abs_of_nonneg (sq_nonneg ‖im z‖), ← abs_mul, a, abs_of_nonneg (by linarith)]
  calc |kQ (re z)| * ‖im z‖ * ‖im z‖ ^ 2 = (|kQ (re z)| * ‖im z‖ ^ 2) * ‖im z‖ := by ring
    _ = kJ (re z) * ‖im z‖ + re z * ‖im z‖ := by rw [k]; ring
    _ ≤ π + 1 := by nlinarith

end S3

end QOU.FluidDynamics
