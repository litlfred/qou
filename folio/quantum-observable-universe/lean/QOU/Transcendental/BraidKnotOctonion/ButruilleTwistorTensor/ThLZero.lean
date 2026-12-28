import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.NfZZero

/-!
# The invariant tensors of the twistor space, step 19 of 29: `thL_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.thL_zero`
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

theorem thL_zero (v : E6) : thL 0 v = toC v 0 := by
  rw [thL_apply, toC_zero, theta]; simp

end QOU.Eightfold.ButruilleNK.Twistor
