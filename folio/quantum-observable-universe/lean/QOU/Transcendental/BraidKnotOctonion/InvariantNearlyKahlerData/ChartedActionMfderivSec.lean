import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData.ChartedActionFderivMoveOne

/-!
# The data of an invariant nearly Kähler structure, step 2 of 6: `ChartedAction.mfderiv_sec`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.mfderiv_sec`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

/-- The differential of the element that moves the base point to `x`. -/
theorem ChartedAction.mfderiv_sec (C : ChartedAction G M) (x : C.Space) :
    mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : C.Space => (C.sec x * (C.sec C.base)⁻¹) • y) C.base =
      ContinuousLinearMap.id ℝ E6 := by
  have h1 : (C.sec x * (C.sec C.base)⁻¹) • C.base = x := by
    rw [mul_smul, C.sec_inv_smul, C.sec_smul]
  rw [(C.hasMFDerivAt_smul _ _).mfderiv, h1, ← C.fderiv_move_one]
  congr 2
  group

end QOU.Eightfold.ButruilleNK
