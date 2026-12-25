import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.Basic
import QOU.MathlibExt.Heun.Nonneg

/-!
# The square of the sum of a Heun series with nonnegative coefficients

Archimedean step: the Cauchy product of an absolutely convergent series with itself.
-/

namespace Heun

open PowerSeries Finset

/-- **The value of a Heun function squared is the value of its square**, where the series of the
square converges absolutely and the coefficients are nonnegative. -/
theorem tsum_sq {a q α β δ : ℚ} (ha : a ≠ 0) (h : ∀ n, 0 ≤ heunCoeff a q α β 1 δ n) {w : ℕ → ℚ}
    (hw : ∀ n, coeff n (heunSeries a q α β 1 δ ^ 2) = w n) {z : ℂ} (hs : Summable fun n => ‖(w n : ℂ) * z ^ n‖) :
    ∑' n, (w n : ℂ) * z ^ n = (∑' n, heunCoeff (a : ℂ) q α β 1 δ n * z ^ n) ^ 2 := by
  have hc (n : ℕ) : heunCoeff (a : ℂ) q α β 1 δ n = (heunCoeff a q α β 1 δ n : ℚ) := by
    have := congrArg (coeff n) (map_heunSeries (q := q) (α := α) (β := β) (δ := δ) (isUnit_iff_ne_zero.2 ha) isUnit_param
      (algebraMap ℚ ℂ))
    simpa [heunSeries, coeff_map] using this.symm
  simp only [hc]
  have hf : Summable fun n => ‖((heunCoeff a q α β 1 δ n : ℚ) : ℂ) * z ^ n‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => ?_) hs
    rw [norm_mul, norm_mul]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    have h1 := (heunCoeff_le_sq h n).trans_eq (hw n)
    rw [Complex.norm_ratCast, Complex.norm_ratCast]
    exact_mod_cast abs_le_abs_of_nonneg (h n) h1
  rw [pow_two, tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hf hf]
  refine tsum_congr fun n => ?_
  rw [← hw, coeff_sq_eq, Rat.cast_sum, sum_mul]
  refine sum_congr rfl fun p hp => ?_
  rw [← mem_antidiagonal.1 hp, pow_add]; push_cast; ring

end Heun
