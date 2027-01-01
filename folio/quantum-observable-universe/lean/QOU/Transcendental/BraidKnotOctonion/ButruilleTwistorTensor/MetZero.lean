import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.VeCZero

/-!
# The invariant tensors of the twistor space, step 22 of 29: `met_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.met_zero`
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

theorem met_zero (v w : E6) : metE T 0 v w = T.x * (toC v 0 * star (toC w 0)).re +
    T.y * ((toC v 1 * star (toC w 1)).re + (toC v 2 * star (toC w 2)).re) := by
  rw [met_eq, nfZ_zero, kaL_zero, thL_zero, thL_zero, zero_mul, Complex.zero_re]; ring

end QOU.Eightfold.ButruilleNK.Twistor
