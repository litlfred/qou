/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFunction.NonrealNeBot

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateIntegral_ana`

The state integral as an analytic function of all parameters, for `τ` off the negative real axis.

Archimedean step: T3 `stateIntegral_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- **Analytic continuation of the state integral.** It is analytic in all parameters, with `τ` in the slit plane, off its true poles. -/
theorem stateIntegral_ana [Nonempty ι] {p : StateParam ι} (hs : p.2 ∈ slitPlane) (h : OffTruePoles p) : MultiAnalytic stateIntegral p := by
  obtain ⟨x, τ₀⟩ := p
  by_cases hi : τ₀.im = 0
  · have h0 : 0 < τ₀.re := by
      rcases hs with h1 | h1
      · exact h1
      · exact absurd hi h1
    obtain ⟨g, ρ, hρ, d, hd, M, hg⟩ := crosses_good h0 hi h
    have h1 := h.eventually hs
    rw [nhds_prod_eq] at h1
    obtain ⟨pa, ha, pb', hb, hab⟩ := Filter.eventually_prod_iff.1 h1
    obtain ⟨R, hR, hR'⟩ := Metric.eventually_nhds_iff_ball.1 ha
    obtain ⟨d', hd0, hd'⟩ := Metric.eventually_nhds_iff_ball.1 hb
    set r := min ρ R
    have hr : 0 < r := lt_min hρ hR
    set δ := min d (d' / 2)
    have hδ : 0 < δ := lt_min hd (by positivity)
    have hgood : ∀ y ∈ ball x r, ∀ τ ∈ closedBall τ₀ δ, OffTruePoles ((y, τ) : StateParam ι) := fun y hy τ hτ =>
      hab (hR' y (ball_subset_ball (min_le_right _ _) hy)) (hd' τ (closedBall_subset_ball (by have := min_le_right d (d' / 2); linarith) hτ))
    have hg' : ∀ y ∈ ball x r, IsBoundedExt splitIntegral g τ₀ δ M y := fun y hy => (hg y (ball_subset_ball (min_le_left _ _) hy)).mono hδ (min_le_left _ _)
    have hGa : ∀ y ∈ ball x r, ∀ τ ∈ closedBall τ₀ δ, τ.im ≠ 0 → MultiAnalytic (fun q : StateParam ι => splitIntegral q.1 q.2) (y, τ) := fun y hy τ hτ hi' =>
      splitIntegral_ana (hgood y hy τ hτ) hi'
    have hU : ball x r ×ˢ ball τ₀ δ ∈ 𝓝 ((x, τ₀) : StateParam ι) := prod_mem_nhds (ball_mem_nhds _ hr) (ball_mem_nhds _ hδ)
    have hgA : MultiAnalytic (fun q : StateParam ι => g q.1 q.2) (x, τ₀) := by
      filter_upwards [hU] with q hq
      obtain ⟨y, τ⟩ := q
      obtain ⟨hy, hτ⟩ := hq
      simp only at hy hτ
      constructor
      · refine IsBoundedExt.continuousAt hi hδ isOpen_ball (fun y hy τ hτ hi' => ?_) hg' hy hτ
        exact ContinuousAt.comp (g := fun q : StateParam ι => splitIntegral q.1 q.2) (f := fun y => ((y, τ) : StateParam ι)) (hGa y hy τ hτ hi').continuousAt (by fun_prop)
      · intro u s hu hus
        have a1 : AnalyticAt ℂ (fun s => (u s).1) s := analyticAt_fst.comp hu
        have a2 : AnalyticAt ℂ (fun s => (u s).2) s := analyticAt_snd.comp hu
        have e1 : ∀ᶠ s in 𝓝 s, (u s).1 ∈ ball x r := a1.continuousAt.eventually (isOpen_ball.mem_nhds (by simp only [hus]; exact hy))
        refine IsBoundedExt.differentiableAt (E := LineParam ι) (X := fun s => (u s).1) (T := fun s => (u s).2) hi hδ ?_ (e1.mono fun s hs => hg' _ hs)
          (a2.eventually_analyticAt.mono fun s hs => hs.differentiableAt) (by simp only [hus]; exact hτ)
        filter_upwards [e1, a1.eventually_analyticAt] with s h2 h3 τ hτ hi'
        exact ((hGa _ h2 τ hτ hi').along (u := fun s => (((u s).1, τ) : StateParam ι)) (h3.prod analyticAt_const) rfl).differentiableAt
    refine hgA.congr ?_
    filter_upwards [hU] with q hq
    obtain ⟨y, τ⟩ := q
    obtain ⟨hy, hτ⟩ := hq
    simp only at hy hτ
    by_cases hi' : τ.im = 0
    · simp only [stateIntegral, if_pos hi']
      haveI := nonreal_neBot τ
      have hcont : ContinuousAt (g y) τ := ((hg' y hy).1.1.differentiableAt (isOpen_ball.mem_nhds hτ)).continuousAt
      unfold limExt
      refine Tendsto.limUnder_eq ((hcont.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds hτ)] with σ h2 h3
      exact (hg' y hy).2.2 σ (ball_subset_closedBall h3) h2
    · simp only [stateIntegral, if_neg hi']; exact ((hg' y hy).2.2 τ (ball_subset_closedBall hτ) hi').symm
  · refine (splitIntegral_ana h hi).congr ?_
    have hc : ContinuousAt (fun q : StateParam ι => q.2.im) (x, τ₀) := by fun_prop
    filter_upwards [hc.eventually_ne hi] with q hq using stateIntegral_of_im hq

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
