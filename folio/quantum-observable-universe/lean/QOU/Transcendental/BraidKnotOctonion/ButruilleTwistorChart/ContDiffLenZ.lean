import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContDiffPtZ

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 8 of 19: `contDiff_lenZ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_lenZ`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem contDiff_lenZ : ContDiff ℝ ∞ fun u => lenZ (toC u) :=
  (contDiff_const.add (contDiff_normSq (contDiff_toC 0))).add
    ((contDiff_normSq (contDiff_toC 1)).add (contDiff_normSq (contDiff_toC 2)))

end QOU.Eightfold.ButruilleNK.Twistor
