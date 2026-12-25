/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowParamNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtExpNegIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsLineBelow
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq

/-!
# The strip function is jointly analytic

Archimedean step: T3 `analyticAt_stripValue`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The strip function is jointly analytic. -/
theorem analyticAt_stripValue (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => stripValue p.2 p.1) (w, b) := by
  obtain ⟨c, h2, h3⟩ := exists_lineBelow hb
  refine (analyticAt_expNegIntegral h2 h3 h0 h1).congr ?_
  have t1 : Tendsto (fun p : ℂ × ℂ => p.1.re) (𝓝 (w, b)) (𝓝 w.re) := by
    exact (continuous_re.comp continuous_fst).tendsto (w, b)
  have t2 : Tendsto (fun p : ℂ × ℂ => p.2) (𝓝 (w, b)) (𝓝 b) := continuous_snd.tendsto (w, b)
  have hin : Tendsto (fun b : ℂ => b⁻¹) (𝓝 b) (𝓝 b⁻¹) := (continuousAt_inv₀ h2.param_ne_zero).tendsto
  have t3 : Tendsto (fun p : ℂ × ℂ => p.2.re + p.2⁻¹.re) (𝓝 (w, b)) (𝓝 (b.re + b⁻¹.re)) :=
    (kernelFamily_faddeev h2 h3).rho.tendsto.comp t2
  filter_upwards [t1.eventually (lt_mem_nhds h0), t1.eventually_lt t3 h1, t2.eventually h2.eventually,
    t2.eventually (hin.eventually h3.eventually)] with p a1 a2 a3 a4
  exact (stripValue_eq a3 a4 a1 a2).symm

end Complex.Faddeev
