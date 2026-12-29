import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.MoveEq

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 12 of 19: `contDiff_lin4`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_lin4`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem contDiff_lin4 (g : Sp2) (i : Fin 4) : ContDiff ℝ ∞ fun u => lin4 g (ptZ (toC u)) i := by
  have k (c : ℂ) (j : Fin 4) : ContDiff ℝ ∞ fun u => c * ptZ (toC u) j :=
    contDiff_const.mul (contDiff_ptZ j)
  fin_cases i
  · exact ((k _ 0).sub (k _ 1)).add ((k _ 2).sub (k _ 3))
  · exact ((k _ 1).add (k _ 0)).add ((k _ 3).add (k _ 2))
  · exact ((k _ 0).sub (k _ 1)).add ((k _ 2).sub (k _ 3))
  · exact ((k _ 1).add (k _ 0)).add ((k _ 3).add (k _ 2))

end QOU.Eightfold.ButruilleNK.Twistor
