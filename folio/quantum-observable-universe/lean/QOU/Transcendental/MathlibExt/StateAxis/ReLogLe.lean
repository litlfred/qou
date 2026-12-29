import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# A bound for the bounded part of the slope

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 re_log_le
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- `|Re((1 + i) log(1 + E))| ≤ 1.415 (ρ + ρ²/(2(1 − ρ)))` for `|E| ≤ ρ < 1`. -/
theorem re_log_le {E : ℂ} {ρ : ℝ} (h : ‖E‖ ≤ ρ) (h1 : ρ < 1) :
    |((1 + I) * log (1 + E)).re| ≤ 1.415 * (ρ ^ 2 * (1 - ρ)⁻¹ / 2 + ρ) := by
  have n : ‖(1 + I : ℂ)‖ ≤ 1.415 := by
    refine abs_le_of_sq_le_sq' ?_ (by norm_num) |>.2
    rw [← normSq_eq_norm_sq, normSq_apply]; norm_num
  have l := norm_log_one_add_le (z := E) (h.trans_lt h1)
  have e : ‖E‖ ^ 2 * (1 - ‖E‖)⁻¹ / 2 + ‖E‖ ≤ ρ ^ 2 * (1 - ρ)⁻¹ / 2 + ρ := by
    have : 0 < 1 - ρ := by linarith
    have : 0 < 1 - ‖E‖ := by linarith
    gcongr
  refine (abs_re_le_norm _).trans ?_
  rw [norm_mul]
  exact mul_le_mul n (l.trans e) (norm_nonneg _) (by norm_num)

end Complex.StateAxis
