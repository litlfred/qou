import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.NormCLiTwoLe
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A bound for the dilogarithm

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 dilog_le
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- `|Li₂(x)| ≤ |x| + |x|²/(4(1 − |x|))` for `|x| < 1`. -/
theorem dilog_le {x : ℂ} (hx : ‖x‖ < 1) : ‖QOU.MathlibExt.cLiTwo x‖ ≤ ‖x‖ + ‖x‖ ^ 2 / (4 * (1 - ‖x‖)) := by
  have n0 := norm_nonneg x
  have p : 0 < 1 - ‖x‖ := by linarith
  have s : Summable fun k : ℕ => x ^ (k + 1) / ((k : ℂ) + 1) ^ 2 := by
    refine Summable.of_norm_bounded (g := fun k => ‖x‖ ^ k) (summable_geometric_of_lt_one n0 hx) fun k => ?_
    rw [norm_div, norm_pow, norm_pow, show ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) by push_cast; rfl, Complex.norm_natCast]
    refine div_le_of_le_mul₀ (by positivity) (by positivity) ?_
    have k1 : (1 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) ^ 2 := one_le_pow₀ (by push_cast; linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)])
    calc ‖x‖ ^ (k + 1) ≤ ‖x‖ ^ k := pow_le_pow_of_le_one n0 hx.le k.le_succ
      _ ≤ _ := le_mul_of_one_le_right (by positivity) k1
  rw [QOU.MathlibExt.cLiTwo, s.tsum_eq_zero_add]
  refine (norm_add_le _ _).trans (add_le_add (by simp) ?_)
  have g := (hasSum_geometric_of_lt_one n0 hx).mul_left (‖x‖ ^ 2 / 4)
  refine (tsum_of_norm_bounded g fun k => ?_).trans (le_of_eq (by field_simp))
  rw [norm_div, norm_pow, norm_pow, show (((k + 1 : ℕ) : ℂ) + 1) = ((k + 2 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast,
    div_mul_eq_mul_div]
  have k1 : (4 : ℝ) ≤ ((k + 2 : ℕ) : ℝ) ^ 2 := by push_cast; nlinarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  have e : ‖x‖ ^ 2 * ‖x‖ ^ k = ‖x‖ ^ (k + 1 + 1) := by ring
  rw [e]
  gcongr

end Complex.StateAxis
