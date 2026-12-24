/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The parameter of an admissible line is not `0`

Archimedean step: T3 `LineBelow.param_ne_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- The parameter of an admissible line is not `0`. -/
theorem LineBelow.param_ne_zero (h : LineBelow c a) : a ≠ 0 := by rintro rfl; simpa using h.2.1

end Complex.Faddeev
