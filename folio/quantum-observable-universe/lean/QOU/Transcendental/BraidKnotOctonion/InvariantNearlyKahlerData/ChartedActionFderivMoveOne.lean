import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler

/-!
# The data of an invariant nearly Kähler structure, step 1 of 6: `ChartedAction.fderiv_move_one`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.fderiv_move_one`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

theorem ChartedAction.fderiv_move_one (C : ChartedAction G M) :
    fderiv ℝ (C.move 1) 0 = ContinuousLinearMap.id ℝ E6 := by
  have h : C.move 1 =ᶠ[𝓝 0] id := by
    filter_upwards [C.φ.open_target.mem_nhds C.zero_mem] with u hu
    change C.φ ((1 : G) • C.φ.symm u) = u
    rw [one_smul, C.φ.right_inv hu]
  rw [h.fderiv_eq]; exact fderiv_id

end QOU.Eightfold.ButruilleNK
