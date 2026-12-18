/-
# The V(2)³ isospin gap: log bound on `(1, 111/100]` (archimedean side)

Analytic half of `QOU/Nuclear/V23GapOrder.lean` (transcendental boundary): with
`ρ = r₀/r₁ = 1 + gapNum/gapDen`, `(16/9)(q−1)³ ≤ log ρ ≤ 4(q−1)³` for `1 < q ≤ 111/100`,
stated without fractions. Issue #14487.
-/
import QOU.Nuclear.V23GapOrder
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace QOU.Nuclear.V23GapOrder

/-! ## Part C: the bound on `(1, 111/100]` (archimedean) -/

/-- For `1 < q ≤ 111/100`: `16 (q−1)³ ≤ 9 log ρ` and `log ρ ≤ 4 (q−1)³`, with `ρ = r₀/r₁ = 1 + gapNum/gapDen`. -/
theorem gap_log_bounds (q : ℝ) (h1 : 1 < q) (h2 : 100 * q ≤ 111) :
    16 * (q - 1) ^ 3 ≤ 9 * Real.log (1 + gapNum q / gapDen q) ∧
      Real.log (1 + gapNum q / gapDen q) ≤ 4 * (q - 1) ^ 3 := by
  have h100 : (100 : ℝ) ≤ 100 * q := by linarith
  have hD := gapDen_pos q h100 h2
  have hP := gapLead_pos q h100 h2
  have hL := gapLowerCert_pos q h100 h2
  have hU := gapUpperCert_pos q h100 h2
  have ht : 0 < q - 1 := by linarith
  have hN : 0 ≤ gapNum q := by
    rw [gapNum_eq q]; exact mul_nonneg (pow_nonneg ht.le 3) hP.le
  have hND : 0 < gapNum q + gapDen q := by linarith
  have hρ : 0 < 1 + gapNum q / gapDen q := by positivity
  constructor
  · have h := Real.one_sub_inv_le_log_of_pos hρ
    have e : 1 - (1 + gapNum q / gapDen q)⁻¹ = gapNum q / (gapNum q + gapDen q) := by
      field_simp; ring
    rw [e] at h
    have key : 16 * (q - 1) ^ 3 * (gapNum q + gapDen q) ≤ 9 * gapNum q := by
      have := gapLower_eq q
      have : 0 ≤ (q - 1) ^ 4 * gapLowerCert q := mul_nonneg (pow_nonneg ht.le 4) hL.le
      linarith
    have hfrac : 16 * (q - 1) ^ 3 ≤ 9 * (gapNum q / (gapNum q + gapDen q)) := by
      rw [← mul_div_assoc, le_div_iff₀ hND]; linarith
    linarith
  · have h := Real.log_le_sub_one_of_pos hρ
    have key : gapNum q ≤ 4 * (q - 1) ^ 3 * gapDen q := by
      have := gapUpper_eq q
      have : 0 ≤ (q - 1) ^ 3 * gapUpperCert q := mul_nonneg (pow_nonneg ht.le 3) hU.le
      linarith
    have : gapNum q / gapDen q ≤ 4 * (q - 1) ^ 3 := by rw [div_le_iff₀ hD]; linarith
    linarith

end QOU.Nuclear.V23GapOrder
