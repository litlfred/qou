import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContinuousSmulM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 4 of 19: `isOpen_cellM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.isOpen_cellM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem isOpen_cellM : IsOpen cellM := by
  have h : cellM = {x | sepM x 0 0 ≠ 0} := Set.ext mem_cellM
  exact h ▸ isOpen_ne_fun (continuous_sepM 0 0) continuous_const

end QOU.Eightfold.ButruilleNK.Twistor
