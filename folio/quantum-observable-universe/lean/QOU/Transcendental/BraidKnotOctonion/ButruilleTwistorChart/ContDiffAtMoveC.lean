import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ContDiffLin4

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 13 of 19: `contDiffAt_moveC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiffAt_moveC`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem contDiffAt_moveC (g : Sp2) (u : E6) (h0 : denZ g u ≠ 0) :
    ContDiffAt ℝ ∞ (moveC g) u := by
  have i0 : ContDiffAt ℝ ∞ (fun u => (denZ g u)⁻¹) u := (contDiff_lin4 g 0).contDiffAt.inv h0
  refine contDiffAt_pi.mpr fun i => ?_
  fin_cases i
  · exact i0.mul (contDiff_lin4 g 1).contDiffAt
  · exact i0.mul (contDiff_lin4 g 2).contDiffAt
  · exact i0.mul (contDiff_lin4 g 3).contDiffAt

end QOU.Eightfold.ButruilleNK.Twistor
