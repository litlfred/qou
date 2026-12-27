import QOU.Transcendental.MathlibExt.CompactSurface.Orders.TendstoCoordinateSymm

/-!
# Orders do not depend on the coordinate: `eventually_coordinate`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 eventually_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

theorem eventually_coordinate {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source)
    {p : X → Prop} : (∀ᶠ w in 𝓝[≠] (e x), p (e.symm w)) ↔ ∀ᶠ y in 𝓝[≠] x, p y := by
  refine ⟨fun h => ?_, fun h => (tendsto_coordinate_symm hx).eventually h⟩
  filter_upwards [(tendsto_coordinate hx).eventually h,
    mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hx)] with y hy hys
  rwa [e.left_inv hys] at hy

end CompactSurface
