/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyAnalyticAt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev

/-!
# Continuity in the strip

Archimedean step: T3 `continuousOn_expNegIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- Continuity in the strip. -/
theorem continuousOn_expNegIntegral (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) :
    ContinuousOn (expNegIntegral c b) {w | 0 < w.re ∧ w.re < b.re + b⁻¹.re} := fun w hw => by
  have h1 := ((kernelFamily_faddeev hg hg').analyticAt c hw.1 hw.2).continuousAt
  have h2 : ContinuousAt (faddeevIntegral c b) w := ContinuousAt.comp (f := fun w => (w, b)) h1 (by fun_prop)
  exact (continuous_exp.continuousAt.comp h2.neg).continuousWithinAt

end Complex.Faddeev
