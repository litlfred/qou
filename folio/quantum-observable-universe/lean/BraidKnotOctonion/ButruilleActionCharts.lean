import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import Mathlib.Geometry.Manifold.ChartedSpace

/-!
# A group action in charts

Let a group `G` with charts in `V` act on a set `M` with charts in `ℝ⁶`. This file writes the product
of `G` in the preferred chart at `1`, and the action in the preferred chart at a point `x` of `M`.
-/

namespace QOU.Eightfold.ButruilleNK

variable {V : Type*} [NormedAddCommGroup V] {G : Type*} [TopologicalSpace G] [ChartedSpace V G]
  [Group G] {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

/-- The inverse of the chart at the unit, moved to `0`. -/
noncomputable def unitChart (a : V) : G := (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + a)

/-- The product in the chart at the unit. -/
noncomputable def chartProd (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    (p : V × V) : V :=
  chartAt V (1 : G) (unitChart p.1 * unitChart p.2) - chartAt V (1 : G) 1

/-- The action in the chart at `x`. -/
noncomputable def chartAct (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    [MulAction G M] (x : M) (p : V × E6) : E6 :=
  chartAt E6 x ((unitChart p.1 : G) • (chartAt E6 x).symm p.2)

theorem unitChart_zero : (unitChart (0 : V) : G) = 1 := by
  rw [unitChart, add_zero, (chartAt V (1 : G)).left_inv (mem_chart_source V 1)]

theorem moved_center (x : M) :
    (unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x) = x := by
  rw [unitChart_zero, one_smul, (chartAt E6 x).left_inv (mem_chart_source E6 x)]

end QOU.Eightfold.ButruilleNK
