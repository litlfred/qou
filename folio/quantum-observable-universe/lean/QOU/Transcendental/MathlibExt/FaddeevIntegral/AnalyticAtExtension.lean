/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtFactor
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsStepsNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AnalyticAtShiftLeftNumerator

/-!
# Joint analyticity off the poles `w b = -m - n b²`

Archimedean step: T3 `analyticAt_extension`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- **Joint analyticity off the poles** `w b = -m - n b²`. -/
theorem analyticAt_extension (hb : 0 < b.re) (hw : ∀ m n : ℕ, w * b ≠ -(m + n * (b * b))) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => extension p.2 p.1) (w, b) := by
  obtain ⟨m, h1, h2⟩ := exists_steps_ne_zero hb hw
  have a1 : AnalyticAt ℂ (fun p : ℂ × ℂ => shiftLeft m p.2 p.1) (w, b) := by
    unfold shiftLeft
    exact (analyticAt_shiftLeft_numerator hb h1).div (Finset.analyticAt_fun_prod _ fun j _ => analyticAt_factor j (w, b))
      (Finset.prod_ne_zero_iff.2 fun j hj => h2 j (Finset.mem_range.1 hj))
  refine a1.congr ?_
  have t2 : ContinuousAt (fun p : ℂ × ℂ => p.2.re) (w, b) := (continuous_re.comp continuous_snd).continuousAt
  have t1 : ContinuousAt (fun p : ℂ × ℂ => (p.1 + m * p.2).re) (w, b) := by fun_prop
  have t3 : ∀ᶠ p : ℂ × ℂ in 𝓝 (w, b), ∀ j ∈ Finset.range m, 1 - expMul p.2 (p.1 + j * p.2) ≠ 0 :=
    (Finset.eventually_all _).2 fun j hj =>
      (analyticAt_factor j (w, b)).continuousAt.eventually_ne (h2 j (Finset.mem_range.1 hj))
  filter_upwards [t2.eventually (lt_mem_nhds hb), t1.eventually (lt_mem_nhds h1), t3] with p a1 a2 a3
  exact (extension_eq a1 a2 fun j hj => a3 j (Finset.mem_range.2 hj)).symm

end Complex.Faddeev
