import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ChartAtSelf

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 8 of 30: `symm_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.symm_zero`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem symm_zero (C : ChartedAction G M) : C.φ.symm 0 = C.o := by rw [← C.zero, C.φ.left_inv C.mem]

end ChartedAction

end QOU.Eightfold.ButruilleNK
