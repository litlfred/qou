import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart.LineLin4

/-!
# The chart of the twistor space and the action of `Sp(2)`, step 18 of 19: `line_moveC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_moveC`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC continuous_ofC continuous_toC inv_sq
  toC_zero inv_mul_mul contDiff_toC contDiff_star contDiff_normSq line_toC line_div ofCL_apply)

variable (g : Sp2) {u : E6}

theorem line_moveC (h0 : denZ g u ≠ 0) (v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => moveC g (u + t • v) i)
      (dactZ (lin4 g) (denZ g u)⁻¹ (toC u) (toC v) i) 0 := by
  have e : u + (0 : ℝ) • v = u := by rw [zero_smul, add_zero]
  have k0 : lin4 g (ptZ (toC (u + (0 : ℝ) • v))) 0 ≠ 0 := by rw [e]; exact h0
  have a1 := line_div (line_lin4 g u v 1) (line_lin4 g u v 0) k0
  have a2 := line_div (line_lin4 g u v 2) (line_lin4 g u v 0) k0
  have a3 := line_div (line_lin4 g u v 3) (line_lin4 g u v 0) k0
  rw [e] at a1 a2 a3
  fin_cases i
  · exact a1
  · exact a2
  · exact a3

end QOU.Eightfold.ButruilleNK.Twistor
