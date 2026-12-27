import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.DkLapEq

/-!
# Divisor sums of a Laplace integral: `summable_sigma_dkLap`

A step of `DivisorLaplace`.

Archimedean step: T2 summable_sigma_dkLap
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem summable_sigma_dkLap {e : ℂ} (hn : ‖e‖ = 1) (he : e.im ≠ 0) {a : ℂ} (ha : 0 < (a * e).re) :
    Summable fun n : ℕ => (ArithmeticFunction.sigma 0 n : ℝ) * ‖dkLap e (2 * Real.pi * n * a)‖ := by
  have hpi := Real.pi_pos
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_)
    (summable_sigma_sq.mul_left (2 / |e.im| / (2 * Real.pi * (a * e).re) ^ 2))
  rcases Nat.eq_zero_or_pos n with rfl | h0
  · simp
  have h0' : (0 : ℝ) < n := by exact_mod_cast h0
  have h1 : (2 * Real.pi * n * a * e).re = 2 * Real.pi * n * (a * e).re := by
    rw [mul_assoc, show (2 * Real.pi * n : ℂ) = ((2 * Real.pi * n : ℝ) : ℂ) by push_cast; rfl,
      re_ofReal_mul]
  have h2 := norm_dkLap_le hn he (X := 2 * Real.pi * n * a) (by rw [h1]; positivity)
  rw [h1] at h2
  rw [norm_natCast]
  have : (0 : ℝ) < |e.im| := abs_pos.2 he
  calc _ ≤ (ArithmeticFunction.sigma 0 n : ℝ) *
        (2 / |e.im| / (2 * Real.pi * n * (a * e).re) ^ 2) := by gcongr
    _ = _ := by rw [one_add_one_eq_two]; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
