/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.CoordFunComp

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `meroAt_comp`

Archimedean step: T3 `meroAt_comp`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [IsManifold 𝓘(ℂ) 1 X] [IsManifold 𝓘(ℂ) 1 Y] {π : X → Y}

/-- A meromorphic function composed with a holomorphic map is meromorphic. -/
theorem meroAt_comp (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) {f : Y → ℂ} {p : X} (hf : MeroAt f (π p)) : MeroAt (f ∘ π) p := by
  have h1 : MeromorphicAt (coordFun (π p) f ∘ chartMap π p) (chartAt ℂ p p) := by
    refine MeromorphicAt.comp_analyticAt ?_ (analyticAt_chartMap hπ p).1
    rw [(analyticAt_chartMap hπ p).2]; exact hf
  exact h1.congr (nhdsWithin_le_nhds (coordFun_comp hπ.continuous f p))

end RiemannSurfaceQuotient
