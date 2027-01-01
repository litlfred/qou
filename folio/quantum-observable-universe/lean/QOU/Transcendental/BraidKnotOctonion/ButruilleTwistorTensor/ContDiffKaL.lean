import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffThL

/-!
# The invariant tensors of the twistor space, step 5 of 29: `contDiff_kaL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_kaL`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

theorem contDiff_kaL : ContDiff ℝ ∞ kaL :=
  (contDiff_csmul (contDiff_star (contDiff_toC 0)) contDiff_const).add
    ((contDiff_csmul (contDiff_star (contDiff_toC 1)) contDiff_const).add
      (contDiff_csmul (contDiff_star (contDiff_toC 2)) contDiff_const))

end QOU.Eightfold.ButruilleNK.Twistor
