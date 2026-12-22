/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `line_ne_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- The line at height `c > 0` misses `0`. -/
theorem line_ne_zero {c : ℝ} (hc : 0 < c) (t : ℝ) : (t : ℂ) + c * I ≠ 0 := fun h => by
  have := congrArg im h; simp at this; exact hc.ne' this

end Complex.Faddeev
