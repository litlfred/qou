import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ToCCpxE

/-!
# The invariant tensors of the twistor space, step 11 of 29: `cpxC_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.cpxC_apply`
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

theorem cpxC_apply (i : Fin 3) (u v : E6) :
    cpxC T i u v = T.q * toC v i + (nfZ u : ℂ) * veC u i * (T.p - T.q) * thL u v := by
  fin_cases i <;> rfl

end QOU.Eightfold.ButruilleNK.Twistor
