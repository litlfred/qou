/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.AnalyticAtChartMap

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `coordFun_comp`

Archimedean step: T3 `coordFun_comp`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

omit [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] in
theorem coordFun_comp (hc : Continuous π) (f : Y → ℂ) (p : X) :
    coordFun (π p) f ∘ chartMap π p =ᶠ[𝓝 (chartAt ℂ p p)] coordFun p (f ∘ π) := by
  filter_upwards [eventually_source hc p] with z hz
  exact congrArg f ((chartAt ℂ (π p)).left_inv hz)

end RiemannSurfaceQuotient
