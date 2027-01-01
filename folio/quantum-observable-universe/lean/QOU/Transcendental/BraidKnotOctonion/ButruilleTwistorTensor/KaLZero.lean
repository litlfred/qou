import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ThLZero

/-!
# The invariant tensors of the twistor space, step 20 of 29: `kaL_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.kaL_zero`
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

theorem kaL_zero (v : E6) : kaL 0 v = 0 := by
  change star (toC 0 0) * _ + (star (toC 0 1) * _ + star (toC 0 2) * _) = _
  rw [toC_zero]; simp

end QOU.Eightfold.ButruilleNK.Twistor
