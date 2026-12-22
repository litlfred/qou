/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyAnalyticAt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev

/-!
# Joint analyticity in `w` and `b`

Archimedean step: T3 `analyticAt_expNegIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- Joint analyticity in `w` and `b`. -/
theorem analyticAt_expNegIntegral (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => expNegIntegral c p.2 p.1) (w, b) := by
  unfold expNegIntegral; exact ((kernelFamily_faddeev hg hg').analyticAt c h0 h1).neg.cexp

end Complex.Faddeev
