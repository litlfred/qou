import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.MetApply

/-!
# The invariant tensors of the twistor space, step 9 of 29: `contDiff_metE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_metE`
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

set_option maxSynthPendingDepth 3 in
theorem contDiff_metE : ContDiff ℝ ∞ (metE T) := by
  have h2 := contDiff_nfZ.mul contDiff_nfZ
  exact (((contDiff_const.mul contDiff_nfZ).smul contDiff_const).sub
    ((contDiff_const.mul h2).smul (contDiff_sqL contDiff_kaL))).add
    ((contDiff_const.mul h2).smul (contDiff_sqL contDiff_thL))

end QOU.Eightfold.ButruilleNK.Twistor
