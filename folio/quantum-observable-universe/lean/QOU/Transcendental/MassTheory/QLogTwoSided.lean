import QOU.Transcendental.MassTheory.QSeriesTwoSided
import QOU.Transcendental.MassTheory.QRogersPentagonEstimate

/-!
# The `q`-logarithm against the logarithm, two-sided

`0 ≤ log_q(1-y) - log(1-y) ≤ (x/6)(y/(1-y)² + log(1-y))` for `0 ≤ y < 1` and `q > 0`, with `x = (q - 1)²/q`.

Archimedean step: T2 log_sub_bounds (the case `w = yⁿ` of `QSeriesTwoSided.weighted_sub_bounds`).
-/

namespace QOU.Transcendental.MassTheory.QLogTwoSided

open SymQIntReciprocalBound QRogersPentagonEstimate QSeriesTwoSided

theorem log_sub_bounds {q y : ℝ} (hq : 0 < q) (h0 : 0 ≤ y) (h1 : y < 1) :
    0 ≤ -Real.log (1 - y) + logq q (1 - y) ∧
      -Real.log (1 - y) + logq q (1 - y) ≤
        (q - 1) ^ 2 / q / 6 * (y / (1 - y) ^ 2 + Real.log (1 - y)) := by
  have hy : |y| < 1 := by rwa [abs_of_nonneg h0]
  have hL := Real.hasSum_pow_div_log_of_abs_lt_one hy
  have hM : HasSum (fun n : ℕ => ((n : ℝ) + 1) * y ^ (n + 1)) (y / (1 - y) ^ 2) := by
    have h := hasSum_coe_mul_geometric_of_norm_lt_one (𝕜 := ℝ) (r := y) (by simpa using hy)
    simpa using (hasSum_nat_add_iff' 1).2 h
  have hneg : logq q (1 - y) = -∑' n : ℕ, y ^ (n + 1) * (symQInt q (n + 1))⁻¹ := by
    rw [logq, ← tsum_neg]
    refine tsum_congr fun n => ?_
    rw [show (1 - y - 1) = -1 * y by ring, mul_pow, pow_succ (-1 : ℝ) n, div_eq_mul_inv]
    have : ((-1 : ℝ) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
    linear_combination -(y ^ (n + 1) * (symQInt q (n + 1))⁻¹) * this
  rw [hneg, ← sub_eq_add_neg, show y / (1 - y) ^ 2 + Real.log (1 - y) =
    y / (1 - y) ^ 2 - -Real.log (1 - y) by ring]
  refine weighted_sub_bounds hq (w := fun n => y ^ (n + 1)) (fun n => by positivity)
    (by simpa only [div_eq_mul_inv] using hL) ?_
  convert hM.sub hL using 2 with n
  rw [div_eq_mul_inv]; ring

end QOU.Transcendental.MassTheory.QLogTwoSided
