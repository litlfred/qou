import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integral_cone`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integral_cone`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

/-- The integral over the cone and the curve, first over `ρ`. -/
lemma integral_cone {a b : ℝ} {f : ℝ × ℝ × ℝ → ℝ} (hf : Integrable f (coneMeas a b)) :
    ∫ q, f q ∂coneMeas a b = ∫ c in Ioc 0 a ×ˢ Ioc 0 b, ∫ ρ in (0 : ℝ)..1, f (ρ, c) := by
  rw [coneMeas, integral_prod_symm _ hf, Measure.prod_restrict, ← Measure.volume_eq_prod]
  exact integral_congr_ae (Filter.Eventually.of_forall fun c => (intervalIntegral.integral_of_le zero_le_one).symm)

end QOU.FluidDynamics.S3
