import QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio.NotExpEqNegSqOfImEqZero

/-!
# `TwistedPeriodEigenvalueRatio`, step 5 of 6: `rescaled_pair`

Split from `QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistedPeriodEigenvalueRatio.lean`.

Archimedean step: T1 rescaled_pair
-/

namespace QOU.Mass.TwistedPeriodEigenvalueRatio

open Complex Real

/-- The pseudo-reflection pair `{1, e^{2πiμ}}`, rescaled by `c` so that the product is `−1`,
is the Hecke pair `{±q, ∓q⁻¹}`: `c² = q⁻²` and `(c·e^{2πiμ})² = q²`. -/
theorem rescaled_pair (μ : ℂ) (q : ℝ) (hq : q ≠ 0) (c : ℂ) (hc : c ≠ 0)
    (h : Complex.exp (2 * π * I * μ) = -((q : ℂ) ^ 2))
    (hprod : (c * Complex.exp (2 * π * I * μ)) * c = -1) :
    c ^ 2 = ((q : ℂ) ^ 2)⁻¹ ∧ (c * Complex.exp (2 * π * I * μ)) ^ 2 = (q : ℂ) ^ 2 := by
  have hqC : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  have hratio : (c * Complex.exp (2 * π * I * μ)) / c = -((q : ℂ) ^ 2) := by
    rw [mul_div_cancel_left₀ _ hc, h]
  have hsq := QOU.Mass.KZLevelFromHeckeNormalisation.eigen_sq_of_product_ratio hqC hc hprod hratio
  refine ⟨hsq, ?_⟩
  rw [mul_pow, hsq, h]
  have hq2 : (q : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 hqC
  field_simp

end QOU.Mass.TwistedPeriodEigenvalueRatio
