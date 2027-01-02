import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ChartAtApply

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 5 of 30: `chartAt_symm_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.chartAt_symm_apply`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem chartAt_symm_apply (x : C.Space) (u : E6) :
    (chartAt E6 x).symm u = C.sec x • (C.φ.symm u : C.Space) := by
  change (C.sec x)⁻¹⁻¹ • (C.φ.symm u : C.Space) = _
  rw [inv_inv]

end ChartedAction

end QOU.Eightfold.ButruilleNK
