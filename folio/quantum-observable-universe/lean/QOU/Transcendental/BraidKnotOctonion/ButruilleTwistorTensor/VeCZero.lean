import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.KaLZero

/-!
# The invariant tensors of the twistor space, step 21 of 29: `veC_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.veC_zero`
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

theorem veC_zero : veC 0 = ![1, 0, 0] := by
  rw [veC, toC_zero]
  refine funext3 ?_ ?_ ?_ <;> simp [vert]

end QOU.Eightfold.ButruilleNK.Twistor
