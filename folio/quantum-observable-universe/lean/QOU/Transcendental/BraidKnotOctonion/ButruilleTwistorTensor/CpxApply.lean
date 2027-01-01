import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.CpxCApply

/-!
# The invariant tensors of the twistor space, step 12 of 29: `cpx_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.cpx_apply`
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

theorem cpx_apply (u v : E6) : toC (cpxE T u v) =
    T.q • toC v + ((T.p - T.q) * ((nfZ u : ℂ) * thL u v)) • vert (toC u) := by
  funext i
  rw [toC_cpxE, cpxC_apply]
  change _ = T.q * toC v i + (T.p - T.q) * ((nfZ u : ℂ) * thL u v) * veC u i
  ring

end QOU.Eightfold.ButruilleNK.Twistor
