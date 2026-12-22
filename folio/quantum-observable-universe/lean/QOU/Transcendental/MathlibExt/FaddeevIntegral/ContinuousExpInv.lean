/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowNe

/-!
# `1/(e^{at}-1)` is continuous along an admissible line

Archimedean step: T3 `continuous_expInv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- `1/(e^{at}-1)` is continuous along an admissible line. -/
theorem continuous_expInv {c : ℝ} {a : ℂ} (h : LineBelow c a) : Continuous fun x => expInv a (contour c x) := by
  unfold expInv
  exact Continuous.inv₀ (by have := continuous_contour c; fun_prop) h.ne

end Complex.Faddeev
