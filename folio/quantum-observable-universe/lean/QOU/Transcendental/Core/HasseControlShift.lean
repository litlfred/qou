import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.Core.HasseControlDef

/-!
# Shift: one step down in `s` costs a factor `n + 1`
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.HasseControl

open QOU.Core.NewtonDifference Finset

open QOU.Transcendental.Core.HasseControl in
/-- One step down in `s` costs one factor of `n + 1`. -/
theorem PolyGrowth.shift {f : ℕ → ℂ} {C : ℝ} {i : ℕ} (h : PolyGrowth f C i) :
    PolyGrowth (fun k : ℕ => ((k : ℂ) + 1) * f k) (2 * C) (i + 1) := by
  intro n
  have hC0 : 0 ≤ C := by
    have := h 0
    simp at this
    exact le_trans (norm_nonneg _) this
  rcases n with _ | m
  · have := h 0
    simp [fwdDiff_zero] at this ⊢
    linarith
  · rw [fwdDiff_shift_mul]
    have h1 := h (m + 1)
    have h2 := h m
    push_cast at h1 ⊢
    have hm : ((m : ℝ) + 1) ^ i ≤ ((m : ℝ) + 1 + 1) ^ i :=
      pow_le_pow_left₀ (by positivity) (by linarith) i
    calc ‖((m : ℂ) + 2) * fwdDiff (m + 1) f - ((m : ℂ) + 1) * fwdDiff m f‖
        ≤ ‖((m : ℂ) + 2)‖ * ‖fwdDiff (m + 1) f‖ + ‖((m : ℂ) + 1)‖ * ‖fwdDiff m f‖ := by
          rw [← norm_mul, ← norm_mul]; exact norm_sub_le _ _
      _ ≤ ((m : ℝ) + 2) * (C * ((m : ℝ) + 1 + 1) ^ i) + ((m : ℝ) + 1) * (C * ((m : ℝ) + 1) ^ i) := by
          have e1 : ‖((m : ℂ) + 2)‖ = (m : ℝ) + 2 := by
            rw [show ((m : ℂ) + 2) = ((m + 2 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
            push_cast; ring
          have e2 : ‖((m : ℂ) + 1)‖ = (m : ℝ) + 1 := by
            rw [show ((m : ℂ) + 1) = ((m + 1 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
            push_cast; ring
          rw [e1, e2]
          gcongr
      _ ≤ 2 * C * ((m : ℝ) + 1 + 1) ^ (i + 1) := by
          rw [pow_succ]
          nlinarith [mul_le_mul_of_nonneg_left hm (show 0 ≤ C * ((m : ℝ) + 1) by positivity),
            pow_nonneg (show (0 : ℝ) ≤ (m : ℝ) + 1 + 1 by positivity) i]


end QOU.Transcendental.Core.HasseControl
