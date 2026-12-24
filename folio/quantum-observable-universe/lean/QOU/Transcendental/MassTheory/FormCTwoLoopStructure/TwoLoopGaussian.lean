import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.GaussianShift

/-!
# `FormCTwoLoopStructure`, step 4 of 12: `twoLoopGaussian`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 twoLoopGaussian
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **Two-loop Gaussian.** For `a > 0` and `ac − b² > 0`,
`∫ dy ∫ dx exp(−(a x² + 2bxy + c y²)) = π / √(ac − b²)`. -/
theorem twoLoopGaussian {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
      π / √(a * c - b ^ 2) := by
  have hinner : ∀ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
      √(π / a) * exp (-((a * c - b ^ 2) / a) * y ^ 2) := by
    intro y
    have hpt : ∀ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2)) =
        exp (-((a * c - b ^ 2) / a) * y ^ 2) * exp (-a * (x + b * y / a) ^ 2) := by
      intro x
      rw [← Real.exp_add]
      congr 1
      field_simp
      ring
    simp_rw [hpt]
    rw [integral_const_mul, gaussian_shift]
    ring
  simp_rw [hinner]
  rw [integral_const_mul, integral_gaussian]
  have hD' : 0 < (a * c - b ^ 2) / a := div_pos hD ha
  rw [← Real.sqrt_mul (div_pos pi_pos ha).le, div_div_eq_mul_div]
  rw [show π / a * (π * a / (a * c - b ^ 2)) = π ^ 2 / (a * c - b ^ 2) by
    field_simp]
  rw [Real.sqrt_div (sq_nonneg π), Real.sqrt_sq pi_pos.le]

end FormCTwoLoopStructure
end QOU.Archimedean
