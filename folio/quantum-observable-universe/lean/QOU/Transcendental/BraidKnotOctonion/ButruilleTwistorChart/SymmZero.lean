import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContDiffAtMoveC

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 14 of 19: `symm_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.symm_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem symm_zero : chartM.symm 0 = point 1 := by
  change point (sectM (toC 0)) = _
  rw [toC_zero]
  exact (point_eq.mpr (by rw [inv_one, one_mul]; exact cellSect_zero_mem _ _)).symm

end QOU.Eightfold.ButruilleNK.Twistor
