/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# `a · (2πi/a) = 2πi`

Archimedean step: T3 `mul_expPeriod`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- `a · (2πi/a) = 2πi`. -/
theorem mul_expPeriod (h : a ≠ 0) : a * expPeriod a = 2 * Real.pi * I := by unfold expPeriod; field_simp

end Complex.Faddeev
