/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoordFunComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.NotConst
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.MeromorphicAtOfComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.CoordCongr

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `meroAt_of_comp`

Archimedean step: T3 `meroAt_of_comp`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

/-- **A function on `Y` is meromorphic if its composition with a holomorphic map is.** -/
theorem meroAt_of_comp (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) {f : Y → ℂ} {F : X → ℂ} {p : X} (hp : Tendsto π (𝓝[≠] p) (𝓝[≠] (π p)))
    (hF : MeroAt F p) (h : f ∘ π =ᶠ[𝓝[≠] p] F) : MeroAt f (π p) := by
  have h1 := meromorphicAt_of_comp (T := coordFun (π p) f) (analyticAt_chartMap hπ p).1 hF (not_const hπ hp)
    ((coordFun_comp hπ.continuous f p).filter_mono nhdsWithin_le_nhds |>.trans (coord_congr h))
  rwa [(analyticAt_chartMap hπ p).2] at h1

end RiemannSurfaceQuotient
