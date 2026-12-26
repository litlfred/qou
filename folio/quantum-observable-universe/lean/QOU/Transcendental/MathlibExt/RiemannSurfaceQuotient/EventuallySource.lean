/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.TendstoChartSymm

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `eventually_source`

Archimedean step: T3 `eventually_source`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

omit [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] in
theorem eventually_source (hc : Continuous π) (p : X) :
    ∀ᶠ z in 𝓝 (chartAt ℂ p p), π ((chartAt ℂ p).symm z) ∈ (chartAt ℂ (π p)).source :=
  (hc.continuousAt.tendsto.comp (tendsto_chart_symm p)).eventually ((chartAt ℂ (π p)).open_source.mem_nhds (mem_chart_source ℂ _))

end RiemannSurfaceQuotient
