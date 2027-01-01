import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `coneK_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `coneK_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma coneK_eq (x y : S3) : coneK x.v y.v = quadInt₂ (dot4 x.v y.v) := by
  refine intervalIntegral.integral_congr fun ρ _ => ?_
  have e : dot4 (ρ • x.v - (1 - ρ) • y.v) (ρ • x.v - (1 - ρ) • y.v) =
      ρ ^ 2 * dot4 x.v x.v + (1 - ρ) ^ 2 * dot4 y.v y.v - 2 * ρ * (1 - ρ) * dot4 x.v y.v := by
    simp only [dot4, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]; ring
  simp only [quad]
  rw [e, dot4_v, dot4_v, mul_one, mul_one]

end QOU.FluidDynamics.S3
