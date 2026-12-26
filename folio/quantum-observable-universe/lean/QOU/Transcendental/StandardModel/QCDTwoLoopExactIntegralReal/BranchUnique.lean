import QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal.Lambert

/-!
# `QCDTwoLoopExactIntegralReal`, step 4 of 4: `qcdTwoLoop_branch_unique`

Split from `QOU.Transcendental.StandardModel.QCDTwoLoopExactIntegralReal` so that each module carries one archimedean step
(transcendental per-theorem strangler). The file's overview is in
`QCDTwoLoopExactIntegralReal.lean`.

Archimedean step: T3 qcdTwoLoop_branch_unique
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel

/-- **Uniqueness of the `W₋₁` branch.** `y ↦ y − ln y` is strictly increasing on
`[1, ∞)`, so the equation `y − ln y = 1 + C/r` has at most one solution `y ≥ 1`. -/
theorem qcdTwoLoop_branch_unique :
    StrictMonoOn (fun y : ℝ => y - Real.log y) (Set.Ici 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Ici 1)
  · intro y hy
    have : (0 : ℝ) < y := lt_of_lt_of_le one_pos hy
    exact (continuousAt_id.sub (Real.continuousAt_log this.ne')).continuousWithinAt
  · intro y hy
    rw [interior_Ici] at hy
    have hy1 : (1 : ℝ) < y := hy
    have hy0 : (0 : ℝ) < y := lt_trans one_pos hy1
    have hd : HasDerivAt (fun y : ℝ => y - Real.log y) (1 - y⁻¹) y :=
      (hasDerivAt_id y).sub (Real.hasDerivAt_log hy0.ne')
    rw [hd.deriv]
    have : y⁻¹ < 1 := inv_lt_one_of_one_lt₀ hy1
    linarith

end QOU.Transcendental.StandardModel
