import QOU.Transcendental.MathlibExt.CompactSurface.Orders.OrdAtEq

/-!
# Orders do not depend on the coordinate: `tendsto_coordinate`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 tendsto_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

/-- Punctured neighbourhoods in a coordinate. -/
theorem tendsto_coordinate {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source) :
    Tendsto e (𝓝[≠] x) (𝓝[≠] (e x)) :=
  tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    ((e.continuousAt hx).tendsto.mono_left nhdsWithin_le_nhds) (by
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds (e.open_source.mem_nhds hx)] with y hy hys h
      exact hy (e.injOn hys hx h))

end CompactSurface
