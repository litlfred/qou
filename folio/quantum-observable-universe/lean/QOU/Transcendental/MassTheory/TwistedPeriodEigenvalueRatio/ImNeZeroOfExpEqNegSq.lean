import QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio.ImEqOfExpEqNegSq

/-!
# `TwistedPeriodEigenvalueRatio`, step 3 of 6: `im_ne_zero_of_exp_eq_neg_sq`

Split from `QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistedPeriodEigenvalueRatio.lean`.

Archimedean step: T3 im_ne_zero_of_exp_eq_neg_sq
-/

namespace QOU.Mass.TwistedPeriodEigenvalueRatio

open Complex Real

/-- **The twist exponent is never real.** For real `q > 1`, `e^{2πiμ} = −q²` forces
`Im μ ≠ 0`. -/
theorem im_ne_zero_of_exp_eq_neg_sq (μ : ℂ) (q : ℝ) (hq : 1 < q)
    (h : Complex.exp (2 * π * I * μ) = -((q : ℂ) ^ 2)) : μ.im ≠ 0 := by
  rw [im_eq_of_exp_eq_neg_sq μ q (by linarith) h]
  have hlog : 0 < Real.log q := Real.log_pos hq
  have hpi : 0 < (π : ℝ) := Real.pi_pos
  intro h0
  have : Real.log q = 0 := by
    field_simp at h0
    linarith
  linarith

end QOU.Mass.TwistedPeriodEigenvalueRatio
