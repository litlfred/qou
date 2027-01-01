import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.LineKaL

/-!
# The invariant tensors of the twistor space, step 27 of 29: `line_veC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_veC`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

variable (T : Par)

variable (g : Sp2) {u : E6}

variable (X : E6)

theorem line_veC (i : Fin 3) : HasDerivAt (fun t : ℝ => veC (0 + t • X) i)
    ((![0, -star (toC X 2), star (toC X 1)] : C3) i) 0 := by
  have s (j : Fin 3) := line_star (line_toC 0 X j)
  fin_cases i
  · refine (((s 0).mul (line_toC 0 X 0)).const_add 1).congr_deriv ?_
    simp [toC_zero]
  · refine ((s 2).neg.add ((s 0).mul (line_toC 0 X 1))).congr_deriv ?_
    simp [toC_zero]
  · refine ((s 1).add ((s 0).mul (line_toC 0 X 2))).congr_deriv ?_
    simp [toC_zero]

end QOU.Eightfold.ButruilleNK.Twistor
