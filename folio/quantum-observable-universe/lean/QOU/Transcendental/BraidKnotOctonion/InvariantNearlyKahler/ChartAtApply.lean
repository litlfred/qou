import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.MemChart

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 4 of 30: `chartAt_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.chartAt_apply`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

instance : ChartedSpace E6 C.Space where
  atlas := Set.range C.chart
  chartAt x := C.chart (C.sec x)⁻¹
  mem_chart_source := C.mem_chart
  chart_mem_atlas _ := ⟨_, rfl⟩

/-- The action of `g` in the chart `φ`. -/
def move (g : G) (u : E6) : E6 := C.φ (g • C.φ.symm u)

theorem chartAt_apply (x y : C.Space) : chartAt E6 x y = C.φ ((C.sec x)⁻¹ • y) := rfl

end ChartedAction

end QOU.Eightfold.ButruilleNK
