/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtShear

/-!
# The factors `1 - e^{2πi (w + r b) b}` are jointly analytic

Archimedean step: T3 `analyticAt_factor`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- The factors `1 - e^{2πi (w + r b) b}` are jointly analytic. -/
theorem analyticAt_factor (r : ℂ) (p : ℂ × ℂ) : AnalyticAt ℂ (fun p : ℂ × ℂ => 1 - expMul p.2 (p.1 + r * p.2)) p := by
  have hx : AnalyticAt ℂ (fun p : ℂ × ℂ => expMul p.2 p.1) (shear r p) := by
    unfold expMul; exact (analyticAt_fst.mul (analyticAt_const.mul analyticAt_snd)).cexp
  have h : AnalyticAt ℂ ((fun p : ℂ × ℂ => expMul p.2 p.1) ∘ shear r) p := hx.comp (analyticAt_shear r p)
  exact analyticAt_const.sub h

end Complex.Faddeev
