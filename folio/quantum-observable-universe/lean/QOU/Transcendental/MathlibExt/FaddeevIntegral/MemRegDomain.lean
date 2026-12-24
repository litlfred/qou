/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowLtExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.EqExpPeriod
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulRotated

/-!
# The closed strip between the two lines lies in the domain

Archimedean step: T3 `mem_regDomain`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- The closed strip between the two lines lies in the domain. -/
theorem mem_regDomain (hg : LineBelow c a) {s : ℂ} (h2 : c ≤ s.re) (h3 : s.re ≤ c + (expPeriod a).im) : s ∈ regDomain a := by
  have hc := hg.1
  have hP := hg.lt_expPeriod
  by_cases hs : s = ((expPeriod a).im : ℂ)
  · simp only [regDomain, mem_setOf_eq, hs, sub_self, mul_zero, dslope_same, Complex.deriv_exp, exp_zero]; exact one_ne_zero
  · have hs' : s - (expPeriod a).im ≠ 0 := sub_ne_zero.2 hs
    have haI : a * I ≠ 0 := mul_ne_zero hg.param_ne_zero I_ne_zero
    simp only [regDomain, mem_setOf_eq]
    rw [dslope_of_ne _ (mul_ne_zero haI hs'), slope_def_field, sub_zero, exp_zero, ← exp_mul_rotated hg.param_ne_zero]
    refine div_ne_zero (sub_ne_zero.2 fun h4 => hs ?_) (mul_ne_zero haI hs')
    have h5 := eq_expPeriod hg.2.1 (t := rotated (expPeriod a) s) (by rw [rotated_im]; linarith) (by rw [rotated_im]; linarith) h4
    refine mul_left_cancel₀ I_ne_zero ?_
    have h6 : I * s + (expPeriod a).re = expPeriod a := h5
    linear_combination h6 - re_add_im (expPeriod a)

end Complex.Faddeev
