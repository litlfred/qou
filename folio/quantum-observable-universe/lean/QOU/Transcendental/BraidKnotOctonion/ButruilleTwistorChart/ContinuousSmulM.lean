import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContinuousSepM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 3 of 19: `continuous_smulM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.continuous_smulM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem continuous_smulM (g : Sp2) : Continuous fun x : TwistM => g • x := by
  refine isEmbedding_sepM.continuous_iff.mpr (continuous_pi fun i => continuous_pi fun j => ?_)
  refine (continuous_finset_sum _ fun a _ => continuous_finset_sum _ fun b _ =>
    continuous_const.mul (continuous_sepM a b)).congr fun x => (sepM_smul g x i j).symm

end QOU.Eightfold.ButruilleNK.Twistor
