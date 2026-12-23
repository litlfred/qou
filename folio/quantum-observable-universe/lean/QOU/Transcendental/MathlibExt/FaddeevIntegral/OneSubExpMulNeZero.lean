/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The multiplier has no zero in the strip

Archimedean step: T3 `one_sub_expMul_ne_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The multiplier has no zero in the strip. -/
theorem one_sub_expMul_ne_zero (hb : 0 < b⁻¹.re) (h0 : 0 < w.re) (h1 : w.re < b⁻¹.re) :
    1 - exp (w * (2 * Real.pi * I * b)) ≠ 0 := by
  intro h
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h).symm
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have h2 : w = n * b⁻¹ := by
    rw [eq_mul_inv_iff_mul_eq₀ hb0]
    apply mul_right_cancel₀ two_pi_I_ne_zero
    linear_combination hn
  have h3 : w.re = n * b⁻¹.re := by rw [h2]; simp
  rw [h3] at h0 h1
  have h4 : (0:ℝ) < n := by by_contra hc; push_neg at hc; nlinarith
  have h5 : (n:ℝ) < 1 := by by_contra hc; push_neg at hc; nlinarith
  have : (0:ℤ) < n := by exact_mod_cast h4
  have : n < (1:ℤ) := by exact_mod_cast h5
  omega

end Complex.Faddeev
