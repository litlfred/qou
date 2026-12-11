import QOU.MassTheory.MTower.ColourTailBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` Partial-Sum Bound for `ColourTailBound` (`ℝ`, `q > 1`)

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/ColourTailBound.lean`:
proves `(q − q⁻¹) Σ_{m<M} ln(1 + x q^{−1−2m}) ≤ x` using `Real.log_le_sub_one_of_pos` and
`ColourTailBound.dilogq_linear_majorant_le`.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourTailBound

open Finset

/-- For `q > 1`, `x ≥ 0` and every `M`: `(q − q⁻¹) Σ_{m<M} ln(1 + x q^{−1−2m}) ≤ x`. -/
theorem dilogq_partial_le {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (M : ℕ) :
    (q - q⁻¹) * ∑ m ∈ range M, Real.log (1 + x * q⁻¹ * (q⁻¹ ^ 2) ^ m) ≤ x := by
  have hq0 : 0 < q := by linarith
  have hqi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hh : 0 < q - q⁻¹ := by linarith
  have hlog : ∀ m ∈ range M, Real.log (1 + x * q⁻¹ * (q⁻¹ ^ 2) ^ m) ≤
      x * q⁻¹ * (q⁻¹ ^ 2) ^ m := by
    intro m _
    have hy : 0 ≤ x * q⁻¹ * (q⁻¹ ^ 2) ^ m := by positivity
    have := Real.log_le_sub_one_of_pos (by linarith : (0 : ℝ) < 1 + x * q⁻¹ * (q⁻¹ ^ 2) ^ m)
    linarith
  exact (mul_le_mul_of_nonneg_left (sum_le_sum hlog) hh.le).trans
    (by simpa only [Ring.inverse_eq_inv'] using
      dilogq_linear_majorant_le hq (isUnit_iff_ne_zero.mpr hq0.ne') hx M)

end QOU.MTower.ColourTailBound
