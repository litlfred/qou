import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.SecInvSmul

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 3 of 30: `mem_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.mem_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem mem_chart (x : C.Space) : x ∈ (C.chart (C.sec x)⁻¹).source := by
  change (C.sec x)⁻¹ • x ∈ C.φ.source
  rw [sec_inv_smul]; exact C.mem

end ChartedAction

end QOU.Eightfold.ButruilleNK
