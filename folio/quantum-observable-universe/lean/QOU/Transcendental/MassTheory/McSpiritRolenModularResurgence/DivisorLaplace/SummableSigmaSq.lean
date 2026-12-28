import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.LSeriesHasSumSigma

/-!
# Divisor sums of a Laplace integral: `summable_sigma_sq`

A step of `DivisorLaplace`.

Archimedean step: T2 summable_sigma_sq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem summable_sigma_sq :
    Summable fun n : ℕ => ‖(ArithmeticFunction.sigma 0 n : ℂ)‖ / (n : ℝ) ^ (1 + 1) := by
  have h1 := (lSeriesHasSum_sigma (s := 2) (by norm_num)).LSeriesSummable.norm
  refine h1.congr fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · simp
  · rw [LSeries.term_of_ne_zero h0.ne', norm_div]
    congr 1
    rw [show (2 : ℂ) = ((2 : ℕ) : ℂ) by norm_num, cpow_natCast, norm_pow, norm_natCast]

end QOU.MassTheory.McSpiritRolenModularResurgence
