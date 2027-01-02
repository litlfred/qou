import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffCpxE

/-!
# The invariant tensors of the twistor space, step 14 of 29: `nfZ_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.nfZ_move`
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

theorem nfZ_move (h0 : denZ g u ≠ 0) :
    nfZ (charted.move g u) = nfZ u * Complex.normSq (denZ g u) := by
  refine inv_of_mul ((Complex.normSq_pos.mpr h0).ne') (Complex.ofReal_injective ?_)
  have h : om (ptZ (actZ (lin4 g) (denZ g u)⁻¹ (toC u)))
      (jhat (ptZ (actZ (lin4 g) (denZ g u)⁻¹ (toC u)))) =
      (denZ g u)⁻¹ * star (denZ g u)⁻¹ * om (ptZ (toC u)) (jhat (ptZ (toC u))) :=
    norm_act (om_lin4 g) (lin4_jhat g) (inv_mul_cancel₀ h0)
  have h1 : star (denZ g u)⁻¹ * star (denZ g u) = 1 := by
    rw [← star_mul', inv_mul_cancel₀ h0, star_one]
  rw [cast_normSq, lenZ_eq, lenZ_eq, toC_move, moveC, h]
  linear_combination om (ptZ (toC u)) (jhat (ptZ (toC u))) *
    (star (denZ g u)⁻¹ * star (denZ g u) * inv_mul_cancel₀ h0 + h1)

end QOU.Eightfold.ButruilleNK.Twistor
