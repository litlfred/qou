/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.AnalyticAtChartMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.PuncturedNeBot

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `not_const`

Archimedean step: T3 `not_const`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

theorem not_const (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) {p : X} (hp : Tendsto π (𝓝[≠] p) (𝓝[≠] (π p))) :
    ¬ ∀ᶠ z in 𝓝 (chartAt ℂ p p), chartMap π p z = chartMap π p (chartAt ℂ p p) := fun h => by
  have h1 : ∀ᶠ x in 𝓝[≠] p, π x ≠ π p := (tendsto_nhdsWithin_iff.1 hp).2
  have h2 : ∀ᶠ x in 𝓝 p, π x = π p := by
    filter_upwards [((chartAt ℂ p).continuousAt (mem_chart_source ℂ p)).tendsto.eventually h, (chartAt ℂ p).open_source.mem_nhds (mem_chart_source ℂ p),
      hπ.continuous.continuousAt.tendsto.eventually ((chartAt ℂ (π p)).open_source.mem_nhds (mem_chart_source ℂ _))] with x h3 h4 h5
    rw [(analyticAt_chartMap hπ p).2, chartMap, (chartAt ℂ p).left_inv h4] at h3
    exact (chartAt ℂ (π p)).injOn h5 (mem_chart_source ℂ _) h3
  haveI := punctured_neBot p
  obtain ⟨x, h3, h4⟩ := (h1.and (nhdsWithin_le_nhds h2)).exists
  exact h3 h4

end RiemannSurfaceQuotient
