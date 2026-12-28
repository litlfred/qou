import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.LineNfZ

/-!
# The invariant tensors of the twistor space, step 25 of 29: `line_thL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_thL`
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

theorem line_thL (v : E6) : HasDerivAt (fun t : ℝ => thL (0 + t • X) v)
    (toC X 1 * toC v 2 - toC X 2 * toC v 1) 0 :=
  (((line_toC 0 X 1).mul_const (toC v 2)).sub ((line_toC 0 X 2).mul_const (toC v 1))).const_add
    (toC v 0)

end QOU.Eightfold.ButruilleNK.Twistor
