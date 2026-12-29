import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.EvenPeriodicNotAnalyticZero

/-!
# Resurgence of partial theta series: the natural boundary

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.not_analytic
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **No analytic continuation at any real point: the real axis is the natural boundary.** -/
theorem EvenPeriodic.not_analytic (h : EvenPeriodic N g) (hg : ∃ n : ℕ, g n ≠ 0) (x : ℝ)
    {E : ℂ → ℂ} (hE : AnalyticAt ℂ E x) :
    ¬ ∀ᶠ w in 𝓝 (x : ℂ), 0 < w.im → E w = partialTheta g w := by
  intro hEq
  -- a rational point nearby
  have h1 := (hE.eventually_analyticAt.and hEq.eventually_nhds)
  have h2 : ∀ᶠ y : ℝ in 𝓝 x, AnalyticAt ℂ E y ∧
      ∀ᶠ w in 𝓝 (y : ℂ), 0 < w.im → E w = partialTheta g w :=
    (continuous_ofReal.tendsto x).eventually h1
  obtain ⟨U, hU, hUo, hxU⟩ := mem_nhds_iff.1 h2
  obtain ⟨r, hr⟩ := Rat.denseRange_cast (𝕜 := ℝ) |>.exists_mem_open hUo ⟨x, hxU⟩
  obtain ⟨hE', hEq'⟩ := hU hr
  have hrc : ((r : ℝ) : ℂ) = r := by push_cast; rfl
  rw [hrc] at hE' hEq'
  have t0 : Tendsto (fun w : ℂ => (r : ℂ) + w) (𝓝 0) (𝓝 (r : ℂ)) := by
    have : Continuous fun w : ℂ => (r : ℂ) + w := by fun_prop
    simpa using this.tendsto 0
  have h3 : Tendsto (fun t : ℝ => partialTheta g (r + I * t)) (𝓝[>] 0) (𝓝 (E r)) := by
    have t1 : Tendsto (fun t : ℝ => (r : ℂ) + I * (t : ℂ)) (𝓝[>] 0) (𝓝 (r : ℂ)) := by
      have : Continuous fun t : ℝ => (r : ℂ) + I * (t : ℂ) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    refine (hE'.continuousAt.tendsto.comp t1).congr' ?_
    filter_upwards [t1.eventually hEq', self_mem_nhdsWithin] with t h4 h5
    refine h4 ?_
    rw [← hrc, add_im, ofReal_im]; simpa using h5
  have h4 := h.twist r (h.mean_of_limit r h3)
  obtain ⟨n, hn⟩ := hg
  refine h4.not_analytic_zero ⟨n, fun h5 => hn ?_⟩ (E := fun w => E (r + w)) ?_ ?_
  · rw [← norm_eq_zero, ← twist_norm g r, h5, norm_zero]
  · have : AnalyticAt ℂ (fun w : ℂ => (r : ℂ) + w) 0 := by fun_prop
    exact AnalyticAt.comp (g := E) (by simpa using hE') this
  · filter_upwards [t0.eventually hEq'] with w h5 h6
    rw [h5 (by rw [← hrc, add_im, ofReal_im, zero_add]; exact h6), h.partialTheta_add r h6]

end MathlibExt.PartialTheta
