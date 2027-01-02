import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.MetMove

/-!
# The invariant tensors of the twistor space, step 17 of 29: `cpx_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.cpx_move`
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

/-- **The endomorphism is invariant.** -/
theorem cpx_move (h0 : denZ g u ≠ 0) (v : E6) :
    cpxE T (charted.move g u) (fderiv ℝ (charted.move g) u v) =
      fderiv ℝ (charted.move g) u (cpxE T u v) := by
  refine toC_inj ?_
  have hl := inv_mul_cancel₀ h0
  have hl' : star (denZ g u) * star (denZ g u)⁻¹ = 1 := by
    rw [← star_mul', mul_inv_cancel₀ h0, star_one]
  have k : dactZ (lin4 g) (denZ g u)⁻¹ (toC u) (vert (toC u)) =
      (star (denZ g u) * (denZ g u)⁻¹) • vert (toC (charted.move g u)) := by
    have h := dact_vert (lin4_jhat g) hl
    rw [toC_move, moveC, mul_smul, ← h, smul_smul, hl', one_smul]
  rw [cpx_apply, thL_move g h0, toC_fderiv_move g h0, toC_fderiv_move g h0, cpx_apply, dact_add,
    dact_smul, dact_smul, k, nfZ_move g h0, cast_normSq, smul_smul]
  congr 2
  linear_combination (T.p - T.q) * nfZ u * star (denZ g u) * (denZ g u)⁻¹ * thL u v * hl

end QOU.Eightfold.ButruilleNK.Twistor
