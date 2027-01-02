import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.NfZMove

/-!
# The invariant tensors of the twistor space, step 15 of 29: `thL_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.thL_move`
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

theorem thL_move (h0 : denZ g u ≠ 0) (v : E6) :
    thL (charted.move g u) (fderiv ℝ (charted.move g) u v) =
      (denZ g u)⁻¹ * (denZ g u)⁻¹ * thL u v := by
  rw [thL_apply, thL_apply, toC_fderiv_move g h0, toC_move]
  exact theta_dact _ (om_lin4 g) (inv_mul_cancel₀ h0)

end QOU.Eightfold.ButruilleNK.Twistor
