/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HomeoCodiscrete

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `tendsto_chart_symm`

Archimedean step: T3 `tendsto_chart_symm`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

omit [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] in
theorem tendsto_chart_symm (p : X) : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
  have := ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p)).tendsto
  rwa [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)] at this

end RiemannSurfaceQuotient
