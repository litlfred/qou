import QOU.Transcendental.MathlibExt.CompactSurface.Orders.EventuallyCoordinate

/-!
# Orders do not depend on the coordinate

`ordAt e f x` is the order of `f` at `x` in the coordinate `e`. `ordAt_comp`: it does not change
under a change of coordinate or under a map that is holomorphic in both directions.

Archimedean step: T3 neBot_punctured
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] {Y : Type u} [TopologicalSpace Y]
  [ChartedSpace ℂ Y]

theorem neBot_punctured (x : X) : Filter.NeBot (𝓝[≠] x) :=
  (tendsto_coordinate_symm (mem_chart_source ℂ x)).neBot

end CompactSurface
