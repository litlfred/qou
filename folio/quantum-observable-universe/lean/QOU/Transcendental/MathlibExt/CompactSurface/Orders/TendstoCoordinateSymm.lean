import QOU.Transcendental.MathlibExt.CompactSurface.Orders.TendstoCoordinate

/-!
# Orders do not depend on the coordinate: `tendsto_coordinate_symm`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 tendsto_coordinate_symm
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

theorem tendsto_coordinate_symm {e : OpenPartialHomeomorph X ℂ} {x : X} (hx : x ∈ e.source) :
    Tendsto e.symm (𝓝[≠] (e x)) (𝓝[≠] x) := by
  refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ ?_ ?_
  · have := (e.continuousAt_symm (e.map_source hx)).tendsto
    rw [e.left_inv hx] at this
    exact this.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (e.open_target.mem_nhds (e.map_source hx))] with w hw hwt h
    exact hw (by rw [← e.right_inv hwt, h]; rfl)

end CompactSurface
