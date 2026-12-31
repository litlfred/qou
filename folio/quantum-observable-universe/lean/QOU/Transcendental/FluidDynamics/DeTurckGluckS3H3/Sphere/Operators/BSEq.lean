import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `BS_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `BS_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- **The Biot–Savart integral is a convolution.** -/
theorem BS_eq (V : S3 → T3) : BS V = fun y => (1 / (4 * π ^ 2)) • conv (kerL 1) V y := funext fun y => by
  change ∫ x in univ, cross (S3.transport y x (V x)) (deriv (DeTurckGluck.kernel .sphere) (dist x y) • gradDist x y) ∂vol = _
  rw [setIntegral_univ, ← integral_mul_left_eq_self _ y, conv, ← integral_smul]
  refine integral_congr_ae ?_
  filter_upwards [ae_ne 1, ae_ne opp] with z h1 h
  exact kernel_eq y h1 h _

end S3

end QOU.FluidDynamics
