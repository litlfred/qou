/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated

/-!
# An integral that depends analytically on two complex parameters

If `F p x` is analytic in `p ∈ ℂ × ℂ` near `p₀` and dominated there by an integrable function of `x`, then
`p ↦ ∫ F p x` is analytic at `p₀`. Mathlib has the derivative of a parametric integral in one variable; the joint
statement needs Osgood's lemma.

Archimedean step: T3 `analyticAt_integral`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

/-- **Analyticity of an integral in two parameters.** -/
theorem analyticAt_integral {α : Type*} [MeasurableSpace α] {μ : Measure α} {F : ℂ × ℂ → α → ℂ} {g : α → ℝ}
    {p₀ : ℂ × ℂ} (hm : ∀ᶠ p in 𝓝 p₀, AEStronglyMeasurable (F p) μ)
    (hd : ∀ᶠ p in 𝓝 p₀, ∀ x, AnalyticAt ℂ (fun p => F p x) p)
    (hb : ∀ᶠ p in 𝓝 p₀, ∀ x, ‖F p x‖ ≤ g x) (hg : Integrable g μ) :
    AnalyticAt ℂ (fun p => ∫ x, F p x ∂μ) p₀ := by
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 (hm.and (hd.and hb))
  refine analyticAt_of_separately isOpen_ball (fun p hp => ?_) (fun p hp => ?_) (fun p hp => ?_)
    (mem_ball_self hr)
  · exact ContinuousAt.continuousWithinAt (continuousAt_of_dominated
      (eventually_of_mem (isOpen_ball.mem_nhds hp) fun q hq => (hrU hq).1)
      (eventually_of_mem (isOpen_ball.mem_nhds hp) fun q hq => Eventually.of_forall (hrU hq).2.2) hg
      (Eventually.of_forall fun x => ((hrU hp).2.1 x).continuousAt))
  · obtain ⟨s, hs, hsU⟩ := Metric.mem_nhds_iff.1 (isOpen_ball.mem_nhds hp)
    have hin : ∀ z ∈ ball p.1 s, (z, p.2) ∈ ball p₀ r := fun z hz => hsU (by
      rw [mem_ball, Prod.dist_eq]; simpa using hz)
    exact differentiableAt_integral_of_dominated (F := fun z x => F (z, p.2) x) hs (fun z hz => (hrU (hin z hz)).1)
      (fun x z hz => (AnalyticAt.comp (g := fun p => F p x) (f := fun z => (z, p.2)) ((hrU (hin z hz)).2.1 x)
        (by fun_prop)).differentiableAt.differentiableWithinAt)
      (fun z hz x => (hrU (hin z hz)).2.2 x) hg
  · obtain ⟨s, hs, hsU⟩ := Metric.mem_nhds_iff.1 (isOpen_ball.mem_nhds hp)
    have hin : ∀ z ∈ ball p.2 s, (p.1, z) ∈ ball p₀ r := fun z hz => hsU (by
      rw [mem_ball, Prod.dist_eq]; simpa using hz)
    exact differentiableAt_integral_of_dominated (F := fun z x => F (p.1, z) x) hs (fun z hz => (hrU (hin z hz)).1)
      (fun x z hz => (AnalyticAt.comp (g := fun p => F p x) (f := fun z => (p.1, z)) ((hrU (hin z hz)).2.1 x)
        (by fun_prop)).differentiableAt.differentiableWithinAt)
      (fun z hz x => (hrU (hin z hz)).2.2 x) hg

end Complex
