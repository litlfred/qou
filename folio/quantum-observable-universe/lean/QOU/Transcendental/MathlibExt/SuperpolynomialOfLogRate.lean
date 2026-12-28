import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# A positive exponential rate beats every polynomial

If `J n ≥ 0` for large `n` and `(c / n) · log (J n)` tends to `V > 0` for some `c > 0`, then `J n`
eventually exceeds `C · n ^ d`, for every `C` and `d`.

Archimedean step: T3 `Real.eventually_mul_pow_lt_of_tendsto_log`
-/

open Filter Topology

namespace Real

theorem eventually_mul_pow_lt_of_tendsto_log {J : ℕ → ℝ} {c V : ℝ} (hc : 0 < c) (hV : 0 < V)
    (hJ : ∀ᶠ n in atTop, 0 ≤ J n) (h : Tendsto (fun n : ℕ => c / n * log (J n)) atTop (𝓝 V))
    (C : ℝ) (d : ℕ) : ∀ᶠ n : ℕ in atTop, C * (n : ℝ) ^ d < J n := by
  have hb : 0 < V / (2 * c) := by positivity
  have ho := ((isLittleO_pow_exp_pos_mul_atTop (k := d) hb).comp_tendsto
    tendsto_natCast_atTop_atTop).bound (show (0 : ℝ) < 1 / (|C| + 1) by positivity)
  filter_upwards [h.eventually_const_lt (half_lt_self hV), ho, eventually_gt_atTop 0, hJ]
    with n hn hon h0 hJn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast h0
  have hlog : V / (2 * c) * n < log (J n) := by
    have h2 : V / 2 * n < c * log (J n) := by
      have := mul_lt_mul_of_pos_right hn hn0
      rwa [show c / n * log (J n) * n = c * log (J n) by field_simp] at this
    rw [show V / (2 * c) * n = V / 2 * n / c by field_simp, div_lt_iff₀ hc]
    linarith
  have hpos : 0 < J n := by
    refine hJn.lt_of_ne fun h' => ?_
    rw [← h', log_zero] at hlog
    exact absurd hlog (not_lt.2 (by positivity))
  have hexp : exp (V / (2 * c) * n) < J n := (lt_log_iff_exp_lt hpos).1 hlog
  simp only [Function.comp_apply, norm_eq_abs, abs_exp] at hon
  rw [abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n : ℝ) ^ d), one_div, inv_mul_eq_div,
    le_div_iff₀ (by positivity)] at hon
  have hp : (0 : ℝ) ≤ (n : ℝ) ^ d := by positivity
  nlinarith [mul_le_mul_of_nonneg_right (le_abs_self C) hp]

end Real
