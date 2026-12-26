/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.CoordFunChart

set_option autoImplicit false

/-!
# Meromorphic functions on a Riemann surface, in the charts: `eventually_coord`

Archimedean step: T3 `eventually_coord`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A property of the values near `p` can be read in the coordinate. -/
theorem eventually_coord {p : X} {f : X → ℂ} {Q : ℂ → Prop} :
    (∀ᶠ z in 𝓝[≠] (chartAt ℂ p p), Q (coordFun p f z)) ↔ ∀ᶠ x in 𝓝[≠] p, Q (f x) := by
  rw [← map_chart, eventually_map]
  refine eventually_congr ?_
  filter_upwards [nhdsWithin_le_nhds (coordFun_chart p f)] with x hx
  rw [← hx]; rfl

end RiemannSurfaceField
