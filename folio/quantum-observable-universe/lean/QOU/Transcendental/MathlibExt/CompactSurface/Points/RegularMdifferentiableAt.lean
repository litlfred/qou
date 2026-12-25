import QOU.Transcendental.MathlibExt.CompactSurface.Points.HasPoleOrdAt

/-!
# The order at a point is a discrete valuation: `regular_mdifferentiableAt`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 regular_mdifferentiableAt
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
variable [CompactSpace X] [ConnectedSpace X]

theorem regular_mdifferentiableAt {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) (regular F) x :=
  mdifferentiableAt_of_coordinate (mdifferentiable_chart x) (mem_chart_source ℂ x)
    ((regular_spec F (mk_rep F) x).2 h).differentiableAt

end CompactSurface
