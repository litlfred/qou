/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodThree
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated

/-!
# An integral that depends analytically on three complex parameters

The version of `Complex.analyticAt_integral` for `ℂ × ℂ × ℂ`.

Archimedean step: T3 `analyticAt_integral_three`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

/-- **Analyticity of an integral in three parameters.** -/
theorem analyticAt_integral_three {α : Type*} [MeasurableSpace α] {μ : Measure α} {F : ℂ × ℂ × ℂ → α → ℂ} {g : α → ℝ}
    {p₀ : ℂ × ℂ × ℂ} (hm : ∀ᶠ p in 𝓝 p₀, AEStronglyMeasurable (F p) μ)
    (hd : ∀ᶠ p in 𝓝 p₀, ∀ x, AnalyticAt ℂ (fun p => F p x) p)
    (hb : ∀ᶠ p in 𝓝 p₀, ∀ x, ‖F p x‖ ≤ g x) (hg : Integrable g μ) :
    AnalyticAt ℂ (fun p => ∫ x, F p x ∂μ) p₀ := by
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 (hm.and (hd.and hb))
  -- one variable at a time, along an analytic curve `ι`
  have key : ∀ (ι : ℂ → ℂ × ℂ × ℂ) (z₀ : ℂ), (∀ z, AnalyticAt ℂ ι z) → ι z₀ ∈ ball p₀ r →
      DifferentiableAt ℂ (fun z => ∫ x, F (ι z) x ∂μ) z₀ := by
    intro ι z₀ hι hz₀
    obtain ⟨s, hs, hsU⟩ := Metric.mem_nhds_iff.1 ((hι z₀).continuousAt (isOpen_ball.mem_nhds hz₀))
    exact differentiableAt_integral_of_dominated (F := fun z x => F (ι z) x) hs (fun z hz => (hrU (hsU hz)).1)
      (fun x z hz => (AnalyticAt.comp (g := fun p => F p x) (f := ι) ((hrU (hsU hz)).2.1 x)
        (hι z)).differentiableAt.differentiableWithinAt)
      (fun z hz x => (hrU (hsU hz)).2.2 x) hg
  refine analyticAt_of_separately_three isOpen_ball (fun p hp => ?_) (fun p hp => key (fun z => (z, p.2)) _ (by fun_prop) hp)
    (fun p hp => key (fun w => (p.1, w, p.2.2)) _ (by fun_prop) hp)
    (fun p hp => key (fun w => (p.1, p.2.1, w)) _ (by fun_prop) hp) (mem_ball_self hr)
  exact ContinuousAt.continuousWithinAt (continuousAt_of_dominated
    (eventually_of_mem (isOpen_ball.mem_nhds hp) fun q hq => (hrU hq).1)
    (eventually_of_mem (isOpen_ball.mem_nhds hp) fun q hq => Eventually.of_forall (hrU hq).2.2) hg
    (Eventually.of_forall fun x => ((hrU hp).2.1 x).continuousAt))

end Complex
