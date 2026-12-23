import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `solid_scale`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `solid_scale`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma solid_scale {c : ℝ} (hc : 0 < c) (c₁ c₂ : ℝ) (z u v : E3) :
    solidForm (c • z) (c₁ • z + c • u) (c₂ • z + c • v) = solidForm z u v := by
  have hn : nrm (c • z) = c * nrm z := by
    rw [nrm, WithLp.toLp_smul, norm_smul, Real.norm_of_nonneg hc.le]; rfl
  have e : (c • z) ⬝ᵥ ((c₁ • z + c • u) ⨯₃ (c₂ • z + c • v)) = c ^ 3 * (z ⬝ᵥ (u ⨯₃ v)) := by
    simp [dotProduct, crossProduct, Fin.sum_univ_three]; ring
  have h1 : solidForm (c • z) (c₁ • z + c • u) (c₂ • z + c • v) = (4 * π)⁻¹ * (nrm (c • z))⁻¹ ^ 3 *
      ((c • z) ⬝ᵥ ((c₁ • z + c • u) ⨯₃ (c₂ • z + c • v))) := by rw [solidForm, bsK, smul_dotProduct, smul_eq_mul]
  have h2 : solidForm z u v = (4 * π)⁻¹ * (nrm z)⁻¹ ^ 3 * (z ⬝ᵥ (u ⨯₃ v)) := by rw [solidForm, bsK, smul_dotProduct, smul_eq_mul]
  rw [h1, h2, e, hn, mul_inv]
  field_simp

end QOU.TripleLinking
