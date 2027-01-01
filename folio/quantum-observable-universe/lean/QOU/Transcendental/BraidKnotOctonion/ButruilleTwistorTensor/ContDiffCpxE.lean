import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.CpxApply

/-!
# The invariant tensors of the twistor space, step 13 of 29: `contDiff_cpxE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_cpxE`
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

theorem contDiff_cpxE : ContDiff ℝ ∞ (cpxE T) := by
  have hn : ContDiff ℝ ∞ fun u => (nfZ u : ℂ) := Complex.ofRealCLM.contDiff.comp contDiff_nfZ
  have h (i : Fin 3) : ContDiff ℝ ∞ (cpxC T i) := contDiff_const.add
    (contDiff_csmul ((hn.mul (contDiff_veC i)).mul contDiff_const) contDiff_thL)
  exact ((contDiff_const.clm_comp (h 0)).add (contDiff_const.clm_comp (h 1))).add
    (contDiff_const.clm_comp (h 2))

end QOU.Eightfold.ButruilleNK.Twistor
