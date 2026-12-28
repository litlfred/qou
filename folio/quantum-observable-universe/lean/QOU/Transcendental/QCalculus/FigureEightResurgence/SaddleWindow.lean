import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# A window for the cosine

One step of the chain in `FigureEightResurgence.lean`.

Take `m = 1` or `m = 1/|ω|`.

Archimedean step: T3 saddle_window
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- A window `0 < s ≤ m` on which `ωs` stays small, for `ω = 2by`. -/
theorem saddle_window {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1) (y : ℝ) : ∃ m : ℝ, 0 < m ∧ m ≤ 1 ∧
    |2 * b * y| * m ≤ 1 ∧ b ^ 2 * (2 * |y| - 1) ≤ (2 * b * y) ^ 2 * m := by
  have hωy : |2 * b * y| = 2 * b * |y| := by rw [abs_mul, abs_of_pos (by positivity)]
  have hω2 : (2 * b * y) ^ 2 = |2 * b * y| ^ 2 := (sq_abs _).symm
  rcases le_total |2 * b * y| 1 with h | h
  · refine ⟨1, one_pos, le_rfl, by linarith, ?_⟩
    rw [mul_one, hω2, hωy, show (2 * b * |y|) ^ 2 = b ^ 2 * (4 * |y| ^ 2) by ring]
    exact mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (2 * |y| - 1 / 2)]) (sq_nonneg b)
  · have h0 : 0 < |2 * b * y| := by linarith
    refine ⟨|2 * b * y|⁻¹, by positivity, inv_le_one_of_one_le₀ h, (mul_inv_cancel₀ h0.ne').le, ?_⟩
    rw [hω2, sq |2 * b * y|, mul_assoc, mul_inv_cancel₀ h0.ne', mul_one, hωy]
    have : b * (b * |y|) ≤ 1 * (b * |y|) := by gcongr
    nlinarith [sq_nonneg b]

end QOU.QCalculus.FigureEightResurgence
