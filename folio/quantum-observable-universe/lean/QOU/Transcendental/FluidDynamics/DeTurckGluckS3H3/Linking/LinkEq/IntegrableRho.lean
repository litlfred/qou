import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integrable_rho`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integrable_rho`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

section Vertex

variable {a b : ℝ} {γ η : ℝ → S3} {p : S3}

/-- An integral over `ρ` is integrable over the two curves. -/
lemma integrable_rho {f : ℝ × ℝ × ℝ → ℝ} (hf : Integrable f (coneMeas a b)) :
    IntegrableOn (fun c => ∫ ρ in (0 : ℝ)..1, f (ρ, c)) (Ioc 0 a ×ˢ Ioc 0 b) := by
  have h := hf.integral_prod_right
  rw [Measure.prod_restrict, ← Measure.volume_eq_prod] at h
  exact h.congr (Filter.Eventually.of_forall fun c => (intervalIntegral.integral_of_le zero_le_one).symm)

end Vertex

end QOU.FluidDynamics.S3
