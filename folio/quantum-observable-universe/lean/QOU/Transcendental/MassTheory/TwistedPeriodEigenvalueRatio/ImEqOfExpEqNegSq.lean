import QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio.NormExpTwoPiIMul

/-!
# `TwistedPeriodEigenvalueRatio`, step 2 of 6: `im_eq_of_exp_eq_neg_sq`

Split from `QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistedPeriodEigenvalueRatio.lean`.

Archimedean step: T3 im_eq_of_exp_eq_neg_sq
-/

namespace QOU.Mass.TwistedPeriodEigenvalueRatio

open Complex Real

/-- **The exponent's imaginary part is the level.** If `e^{2πiμ} = −q²` with real `q > 0`,
then `Im μ = −ln q / π`. -/
theorem im_eq_of_exp_eq_neg_sq (μ : ℂ) (q : ℝ) (hq : 0 < q)
    (h : Complex.exp (2 * π * I * μ) = -((q : ℂ) ^ 2)) :
    μ.im = -Real.log q / π := by
  have hnorm : Real.exp (-(2 * π * μ.im)) = q ^ 2 := by
    rw [← norm_exp_two_pi_I_mul, h, norm_neg, norm_pow, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos hq]
  have hlog : -(2 * π * μ.im) = Real.log (q ^ 2) := by
    rw [← hnorm, Real.log_exp]
  rw [Real.log_pow] at hlog
  have hpi : (π : ℝ) ≠ 0 := Real.pi_ne_zero
  field_simp
  push_cast at hlog
  linarith

end QOU.Mass.TwistedPeriodEigenvalueRatio
