/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The shear is analytic

Archimedean step: T3 `analyticAt_shear`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- The shear is analytic. -/
theorem analyticAt_shear (r : ℂ) (p : ℂ × ℂ) : AnalyticAt ℂ (shear r) p :=
  (analyticAt_fst.add (analyticAt_const.mul analyticAt_snd)).prod analyticAt_snd

end Complex.Faddeev
