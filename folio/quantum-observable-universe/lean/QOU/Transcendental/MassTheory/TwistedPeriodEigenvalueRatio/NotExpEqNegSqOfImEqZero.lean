import QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio.ImNeZeroOfExpEqNegSq

/-!
# `TwistedPeriodEigenvalueRatio`, step 4 of 6: `not_exp_eq_neg_sq_of_im_eq_zero`

Split from `QOU.Transcendental.MassTheory.TwistedPeriodEigenvalueRatio` so that each module carries one archimedean step
(issue #12834). The file's overview is in `TwistedPeriodEigenvalueRatio.lean`.

Archimedean step: T3 not_exp_eq_neg_sq_of_im_eq_zero
-/

namespace QOU.Mass.TwistedPeriodEigenvalueRatio

open Complex Real

/-- Refutation form: a **real** exponent never gives the Hecke ratio. Scope-(b), invariant =
the modulus of the monodromy eigenvalue. -/
theorem not_exp_eq_neg_sq_of_im_eq_zero (μ : ℂ) (q : ℝ) (hq : 1 < q) (h0 : μ.im = 0) :
    Complex.exp (2 * π * I * μ) ≠ -((q : ℂ) ^ 2) :=
  fun h => im_ne_zero_of_exp_eq_neg_sq μ q hq h h0

end QOU.Mass.TwistedPeriodEigenvalueRatio
