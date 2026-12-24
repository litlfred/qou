/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpPeriodIm

/-!
# An admissible line runs below the first zero

Archimedean step: T3 `LineBelow.lt_expPeriod`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- An admissible line runs below the first zero. -/
theorem LineBelow.lt_expPeriod (h : LineBelow c a) : c < (expPeriod a).im := by
  rw [expPeriod_im, lt_div_iff₀ (normSq_pos.2 h.param_ne_zero)]; exact h.2.2

end Complex.Faddeev
