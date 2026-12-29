import QOU.BraidsAndKnots.BorromeanConnectedPart
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Two-sided bounds for the three-party term of the Borromean rings

`φ = log (V_Bor/δ²) = log (1 - y)`, `y = u² (u + 3)/(u + 4)`, `u = t + t⁻¹ - 2`. The logarithm is
defined where `u³ + 3u² < u + 4`, in particular for `u ≤ 1`.

Archimedean step: T2 log_connected_bounds
-/

namespace QOU.BraidsAndKnots.BorromeanConnectedPart

/-- For `t > 0` and `u = t + t⁻¹ - 2 ≤ 1`, with `y = u² (u + 3)/(u + 4)`:
`0 ≤ y < 1` and `(3/4) (log t)⁴ ≤ y ≤ -log (1 - y) ≤ y/(1 - y)`. -/
theorem log_connected_bounds {t u y : ℝ} (ht : 0 < t) (hu : u = t + t⁻¹ - 2) (hu1 : u ≤ 1)
    (hy : y = u ^ 2 * (u + 3) / (u + 4)) :
    y < 1 ∧ 3 / 4 * Real.log t ^ 4 ≤ y ∧ y ≤ -Real.log (1 - y) ∧
      -Real.log (1 - y) ≤ y / (1 - y) := by
  have hL : Real.log t ^ 2 ≤ u := by
    have h1 : (Real.log t / 2) ^ 2 ≤ Real.sinh (Real.log t / 2) ^ 2 := by
      rw [← sq_abs (Real.log t / 2), ← sq_abs (Real.sinh _), Real.abs_sinh]
      exact pow_le_pow_left₀ (abs_nonneg _) (Real.self_le_sinh_iff.2 (abs_nonneg _)) 2
    have h2 := Real.cosh_two_mul (Real.log t / 2)
    rw [mul_div_cancel₀ _ (two_ne_zero' ℝ), Real.cosh_log ht, Real.cosh_sq] at h2
    rw [hu]; linarith
  have h0 : 0 ≤ u := (sq_nonneg _).trans hL
  have hy1 : y < 1 := by rw [hy, div_lt_one (by linarith)]; nlinarith
  have hp : 0 < 1 - y := by linarith
  refine ⟨hy1, ?_, by linarith [Real.log_le_sub_one_of_pos hp], ?_⟩
  · have h4 : Real.log t ^ 4 ≤ u ^ 2 := by nlinarith [sq_nonneg (Real.log t)]
    rw [hy, le_div_iff₀ (by linarith)]
    nlinarith [mul_nonneg h0 (sq_nonneg u)]
  · have := Real.one_sub_inv_le_log_of_pos hp
    have e : y / (1 - y) = (1 - y)⁻¹ - 1 := by field_simp; ring
    rw [e]; linarith

end QOU.BraidsAndKnots.BorromeanConnectedPart
