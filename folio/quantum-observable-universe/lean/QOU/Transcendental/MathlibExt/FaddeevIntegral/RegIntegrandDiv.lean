/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulRotated

/-!
# Off the pole the regularised function gives back the integrand

Archimedean step: T3 `regIntegrand_div`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a w : ℂ}

/-- Off the pole the regularised function gives back the integrand. -/
theorem regIntegrand_div (ha : a ≠ 0) {s : ℂ} (hs : s ≠ ((expPeriod a).im : ℂ)) :
    regIntegrand a w s / (s - (expPeriod a).im) = exp (w * rotated (expPeriod a) s) * expInv a (rotated (expPeriod a) s) := by
  have hs' : s - (expPeriod a).im ≠ 0 := sub_ne_zero.2 hs
  have haI : a * I ≠ 0 := mul_ne_zero ha I_ne_zero
  unfold regIntegrand expInv
  rw [dslope_of_ne _ (mul_ne_zero haI hs'), slope_def_field, sub_zero, exp_zero, exp_mul_rotated ha]
  field_simp

end Complex.Faddeev
