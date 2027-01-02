import QOU.Transcendental.MathlibExt.StateAxis.ReLogLe
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The slope conditions for the two saddles of 5_2

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 crit_tails
-/

set_option autoImplicit false

namespace Complex.StateAxis



/-- **The slopes in the four tails**, for `σ = x + y` (the mirror image) and `σ = x − y` (the knot `5₂`). -/
theorem crit_tails {x y : ℝ} (x1 : -(7 / 10) < x) (x2 : x < -(2 / 3)) (y1 : 0.1285 < y) (y2 : y < 0.1372) :
    ((∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * (1 + (x + y)))) →
        Real.pi / 2 * (x + y) + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -(1 / 20)) ∧
      ∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * (x + y)) →
        1 / 20 ≤ -(Real.pi * (x + y)) + 3 / 2 * ((1 + I) * log (1 + E)).re) ∧
    (∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * (1 + (x - y)))) →
        Real.pi * (x - y) + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -(1 / 20)) ∧
      ∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * (x - y)) →
        1 / 20 ≤ -(Real.pi / 2 * (x - y)) + 3 / 2 * ((1 + I) * log (1 + E)).re := by
  have pi1 := Real.pi_gt_d2
  have pi2 := Real.pi_lt_d2
  have ex : ∀ a : ℝ, 0 ≤ a → ∀ u ρ : ℝ, u ≤ -a → 1 ≤ ρ * (1 + a + a ^ 2 / 2 + a ^ 3 / 6) → Real.exp u ≤ ρ := by
    intro a ha u ρ hu h
    have s := Real.sum_le_exp_of_nonneg ha 4
    norm_num [Finset.sum_range_succ, Nat.factorial] at s
    have e : Real.exp u * Real.exp a ≤ 1 := by rw [← Real.exp_add]; exact Real.exp_le_one_iff.2 (by linarith)
    have r0 : 0 < ρ := by
      by_contra h'
      have : 0 < 1 + a + a ^ 2 / 2 + a ^ 3 / 6 := by positivity
      nlinarith
    have : 1 ≤ ρ * Real.exp a := h.trans (by gcongr)
    exact le_of_mul_le_mul_right (e.trans this) (Real.exp_pos a)
  have q1 : Real.pi * (x + y) ≤ 3.14 * (x + y) := mul_le_mul_of_nonpos_right pi1.le (by linarith)
  have q2 : Real.pi * (x - y) ≤ 3.14 * (x - y) := mul_le_mul_of_nonpos_right pi1.le (by linarith)
  refine ⟨⟨fun E hE => ?_, fun E hE => ?_⟩, fun E hE => ?_, fun E hE => ?_⟩
  · have b := abs_le.1 ((re_log_le (hE.trans (ex 1.34 (by norm_num) _ 0.28 (by nlinarith) (by norm_num))) (by norm_num)).trans
      (show _ ≤ (0.4733 : ℝ) by norm_num))
    linarith [b.2]
  · have b := abs_le.1 ((re_log_le (hE.trans (ex 1.6 (by norm_num) _ 0.25 (by nlinarith) (by norm_num))) (by norm_num)).trans
      (show _ ≤ (0.4129 : ℝ) by norm_num))
    linarith [b.1]
  · have b := abs_le.1 ((re_log_le (hE.trans (ex 0.51 (by norm_num) _ 0.61 (by nlinarith) (by norm_num))) (by norm_num)).trans
      (show _ ≤ (1.5384 : ℝ) by norm_num))
    linarith [b.2]
  · have b := abs_le.1 ((re_log_le (hE.trans (ex 2.4 (by norm_num) _ 0.12 (by nlinarith) (by norm_num))) (by norm_num)).trans
      (show _ ≤ (0.1816 : ℝ) by norm_num))
    linarith [b.1]

end Complex.StateAxis
