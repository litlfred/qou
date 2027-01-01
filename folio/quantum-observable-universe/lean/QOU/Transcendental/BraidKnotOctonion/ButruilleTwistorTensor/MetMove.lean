import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ThLMove

/-!
# The invariant tensors of the twistor space, step 16 of 29: `met_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.met_move`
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

/-- **The metric is invariant.** -/
theorem met_move (h0 : denZ g u ≠ 0) (v w : E6) :
    metE T (charted.move g u) (fderiv ℝ (charted.move g) u v) (fderiv ℝ (charted.move g) u w) =
      metE T u v w := by
  have ha := (Complex.normSq_pos.mpr h0).ne'
  have h1 : herm (ptZ (toC (charted.move g u))) (dZ (toC (fderiv ℝ (charted.move g) u v)))
      (dZ (toC (fderiv ℝ (charted.move g) u w))) =
      ((Complex.normSq (denZ g u)⁻¹ * Complex.normSq (denZ g u)⁻¹ : ℝ) : ℂ) *
        herm (ptZ (toC u)) (dZ (toC v)) (dZ (toC w)) := by
    rw [toC_fderiv_move g h0, toC_fderiv_move g h0, toC_move, Complex.ofReal_mul,
      ← Complex.mul_conj]
    exact herm_dact (om_lin4 g) (lin4_jhat g) (inv_mul_cancel₀ h0) _ _
  rw [met_apply, met_apply, thL_move g h0, thL_move g h0, h1, re_factor, Complex.re_ofReal_mul,
    nfZ_move g h0, Complex.normSq_mul, Complex.normSq_inv]
  have ia := mul_inv_cancel₀ ha
  set a := Complex.normSq (denZ g u)
  linear_combination (T.y * (nfZ u * nfZ u) *
    (herm (ptZ (toC u)) (dZ (toC v)) (dZ (toC w))).re +
      (T.x - T.y) * (nfZ u * nfZ u) * (thL u v * star (thL u w)).re) * (a * a⁻¹ + 1) * ia

end QOU.Eightfold.ButruilleNK.Twistor
