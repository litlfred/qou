import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.SecSmul

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 2 of 30: `sec_inv_smul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.sec_inv_smul`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem sec_inv_smul (x : C.Space) : (C.sec x)⁻¹ • x = C.base := by
  rw [inv_smul_eq_iff, sec_smul]

end ChartedAction

end QOU.Eightfold.ButruilleNK
