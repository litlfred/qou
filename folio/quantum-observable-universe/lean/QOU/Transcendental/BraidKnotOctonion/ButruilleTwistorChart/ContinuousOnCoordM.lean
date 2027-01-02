import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.IsOpenCellM

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 5 of 19: `continuousOn_coordM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.continuousOn_coordM`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

theorem continuousOn_coordM : ContinuousOn coordM cellM := by
  have h0 : ContinuousOn (fun x => (sepM x 0 0)⁻¹) cellM :=
    (continuous_sepM 0 0).continuousOn.inv₀ fun x hx => (mem_cellM x).mp hx
  refine (continuous_ofC.comp_continuousOn (continuousOn_pi.mpr fun i => ?_)).congr coordM_eq
  fin_cases i
  · exact h0.mul (continuous_sepM 1 0).continuousOn
  · exact h0.mul (continuous_sepM 2 0).continuousOn
  · exact h0.mul (continuous_sepM 3 0).continuousOn

end QOU.Eightfold.ButruilleNK.Twistor
