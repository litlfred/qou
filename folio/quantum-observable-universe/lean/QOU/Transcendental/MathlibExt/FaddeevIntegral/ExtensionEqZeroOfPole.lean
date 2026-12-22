/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulEqOneOfMulEqInt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LeftStepsLe

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `extension_eq_zero_of_pole`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- At its poles the extension takes the value `0`, by the convention `x / 0 = 0`. -/
theorem extension_eq_zero_of_pole (hb : 0 < b.re) {m n : ℕ} (h : w * b = -(m + n * (b * b))) : extension b w = 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hr : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have h1 : (w + n * b) * b = ((-(m:ℤ) : ℤ) : ℂ) := by push_cast; linear_combination h
  have hlt : n < leftSteps b w := by
    by_contra hc
    have h2 := (leftSteps_le_iff hb n).1 (not_lt.1 hc)
    have h3 : w + n * b = -(m:ℂ) * b⁻¹ := by
      rw [eq_mul_inv_iff_mul_eq₀ hb0, h1]; push_cast; ring
    rw [h3] at h2
    have h4 : (-(m:ℂ) * b⁻¹).re = -(m * b⁻¹.re) := by simp
    rw [h4] at h2
    have : 0 ≤ (m:ℝ) * b⁻¹.re := by positivity
    linarith
  unfold extension shiftLeft
  rw [Finset.prod_eq_zero (Finset.mem_range.2 hlt) (by rw [expMul_eq_one_of_mul_eq_int h1, sub_self]), div_zero]

end Complex.Faddeev
