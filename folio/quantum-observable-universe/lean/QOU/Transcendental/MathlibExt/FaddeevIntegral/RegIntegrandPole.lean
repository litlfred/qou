/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The residue

Archimedean step: T3 `regIntegrand_pole`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a w : ℂ}

/-- The residue. -/
theorem regIntegrand_pole (a w : ℂ) : regIntegrand a w (expPeriod a).im = exp (w * expPeriod a) / (a * I) := by
  have h : rotated (expPeriod a) (expPeriod a).im = expPeriod a := by unfold rotated; linear_combination re_add_im (expPeriod a)
  unfold regIntegrand; rw [h, sub_self, mul_zero, dslope_same, Complex.deriv_exp, exp_zero, mul_one]

end Complex.Faddeev
