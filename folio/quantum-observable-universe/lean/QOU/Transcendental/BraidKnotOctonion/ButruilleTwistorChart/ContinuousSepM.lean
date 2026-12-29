import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.IsEmbeddingSepM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 2 of 19: `continuous_sepM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.continuous_sepM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

instance : T2Space TwistM := isEmbedding_sepM.t2Space

theorem continuous_sepM (i j : Fin 4) : Continuous fun x => sepM x i j :=
  (continuous_apply j).comp ((continuous_apply i).comp isEmbedding_sepM.continuous)

end QOU.Eightfold.ButruilleNK.Twistor
