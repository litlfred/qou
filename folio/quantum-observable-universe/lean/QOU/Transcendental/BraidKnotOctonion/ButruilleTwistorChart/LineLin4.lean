import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.LinePtZ

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 17 of 19: `line_lin4`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_lin4`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

variable (g : Sp2) {u : E6}

theorem line_lin4 (u v : E6) (i : Fin 4) :
    HasDerivAt (fun t : ℝ => lin4 g (ptZ (toC (u + t • v))) i) (lin4 g (dZ (toC v)) i) 0 := by
  have k (c : ℂ) (j : Fin 4) := (line_ptZ u v j).const_mul c
  fin_cases i
  · exact ((k _ 0).sub (k _ 1)).add ((k _ 2).sub (k _ 3))
  · exact ((k _ 1).add (k _ 0)).add ((k _ 3).add (k _ 2))
  · exact ((k _ 0).sub (k _ 1)).add ((k _ 2).sub (k _ 3))
  · exact ((k _ 1).add (k _ 0)).add ((k _ 3).add (k _ 2))

end QOU.Eightfold.ButruilleNK.Twistor
