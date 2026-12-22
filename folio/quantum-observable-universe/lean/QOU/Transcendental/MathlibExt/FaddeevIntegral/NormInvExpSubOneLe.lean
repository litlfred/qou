/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Bound for `1/(e^s-1)` away from `Re s = 0`

Archimedean step: T3 `norm_inv_exp_sub_one_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- Bound for `1/(e^s-1)` away from `Re s = 0`. -/
theorem norm_inv_exp_sub_one_le {s : ℂ} (h : 1 ≤ |s.re|) :
    ‖(exp s - 1)⁻¹‖ ≤ 2 ∧ ‖(exp s - 1)⁻¹‖ ≤ 2 * Real.exp (-s.re) := by
  have he : ‖exp s‖ = Real.exp s.re := norm_exp s
  have h2 : (2:ℝ) ≤ Real.exp 1 := by linarith [Real.add_one_le_exp (1:ℝ)]
  rw [norm_inv]
  rcases le_abs.1 h with h | h
  · have h3 : Real.exp 1 ≤ Real.exp s.re := Real.exp_le_exp.2 h
    have h4 : Real.exp s.re / 2 ≤ ‖exp s - 1‖ := by
      have := norm_sub_norm_le (exp s) 1
      rw [he, norm_one] at this; linarith
    have hp : (0:ℝ) < Real.exp s.re / 2 := by positivity
    have h5 := inv_anti₀ hp h4
    have h6 : (Real.exp s.re / 2)⁻¹ = 2 * Real.exp (-s.re) := by rw [Real.exp_neg]; field_simp
    rw [h6] at h5
    refine ⟨h5.trans ?_, h5⟩
    have : Real.exp (-s.re) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    linarith
  · have h3 : Real.exp s.re ≤ 1/2 := by
      have h7 : Real.exp s.re ≤ Real.exp (-1) := Real.exp_le_exp.2 (by linarith)
      rw [Real.exp_neg] at h7
      exact h7.trans (by rw [one_div]; exact inv_anti₀ (by norm_num) h2)
    have h4 : (1:ℝ)/2 ≤ ‖exp s - 1‖ := by
      have := norm_sub_norm_le 1 (exp s)
      rw [he, norm_one, norm_sub_rev] at this; linarith
    have h5 := inv_anti₀ (by norm_num) h4
    have : 1 ≤ Real.exp (-s.re) := Real.one_le_exp (by linarith)
    norm_num at h5
    exact ⟨h5, by linarith⟩

end Complex.Faddeev
