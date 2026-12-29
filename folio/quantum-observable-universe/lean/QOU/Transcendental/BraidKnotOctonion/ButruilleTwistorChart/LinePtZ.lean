import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.ToCMove

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 16 of 19: `line_ptZ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_ptZ`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

variable (g : Sp2) {u : E6}

theorem line_ptZ (u v : E6) (i : Fin 4) :
    HasDerivAt (fun t : ℝ => ptZ (toC (u + t • v)) i) (dZ (toC v) i) 0 := by
  fin_cases i
  · exact hasDerivAt_const _ _
  · exact line_toC u v 0
  · exact line_toC u v 1
  · exact line_toC u v 2

end QOU.Eightfold.ButruilleNK.Twistor
