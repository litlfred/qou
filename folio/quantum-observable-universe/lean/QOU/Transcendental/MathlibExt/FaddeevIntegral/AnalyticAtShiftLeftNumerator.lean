/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtShear
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtHalfPlaneValue

/-!
# The numerator of the extension is jointly analytic

Archimedean step: T3 `analyticAt_shiftLeft_numerator`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- The numerator of the extension is jointly analytic. -/
theorem analyticAt_shiftLeft_numerator (hb : 0 < b.re) {m : ℕ} (h : 0 < (w + m * b).re) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => halfPlaneValue p.2 (p.1 + m * p.2)) (w, b) := by
  have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => halfPlaneValue p.2 p.1) (shear m (w, b)) := analyticAt_halfPlaneValue hb h
  have h3 : AnalyticAt ℂ ((fun p : ℂ × ℂ => halfPlaneValue p.2 p.1) ∘ shear m) (w, b) := h2.comp (analyticAt_shear _ _)
  exact h3

end Complex.Faddeev
