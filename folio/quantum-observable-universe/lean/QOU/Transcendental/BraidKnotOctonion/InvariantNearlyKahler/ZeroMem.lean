import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.SymmZero

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 9 of 30: `zero_mem`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.zero_mem`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem zero_mem (C : ChartedAction G M) : (0 : E6) ∈ C.φ.target := by
  rw [← C.zero]; exact C.φ.map_source C.mem

end ChartedAction

end QOU.Eightfold.ButruilleNK
