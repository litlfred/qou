/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The contour is continuous

Archimedean step: T3 `continuous_contour`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ}

/-- The contour is continuous. -/
theorem continuous_contour (c : ℝ) : Continuous (contour c) := by unfold contour; fun_prop

end Complex.Faddeev
