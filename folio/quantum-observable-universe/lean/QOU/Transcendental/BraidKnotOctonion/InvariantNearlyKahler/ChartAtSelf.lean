import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ChartAtTarget

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 7 of 30: `chartAt_self`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.chartAt_self`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem chartAt_self (x : C.Space) : chartAt E6 x x = 0 := by
  rw [chartAt_apply, sec_inv_smul]; exact C.zero

end ChartedAction

end QOU.Eightfold.ButruilleNK
