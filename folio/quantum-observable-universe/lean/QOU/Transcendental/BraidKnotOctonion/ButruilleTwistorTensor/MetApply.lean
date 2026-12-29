import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.MetEq

/-!
# The invariant tensors of the twistor space, step 8 of 29: `met_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.met_apply`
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

theorem met_apply (u v w : E6) : metE T u v w =
    T.y * (nfZ u * nfZ u) * (herm (ptZ (toC u)) (dZ (toC v)) (dZ (toC w))).re +
      (T.x - T.y) * (nfZ u * nfZ u) * (thL u v * star (thL u w)).re := by
  have h1 : herm (ptZ (toC u)) (dZ (toC v)) (dZ (toC w)) = (lenZ (toC u) : ℂ) *
      (toC v 0 * star (toC w 0) + toC v 1 * star (toC w 1) + toC v 2 * star (toC w 2)) -
        kaL u v * star (kaL u w) := by
    rw [herm, lenZ_eq, kaL_apply, kaL_apply]
    have h2 : om (ptZ (toC u)) (jhat (dZ (toC w))) =
        star (om (dZ (toC w)) (jhat (ptZ (toC u)))) := by
      simp [om, dZ, jhat, ptZ]; ring
    rw [h2]
    congr 2
    simp [om, dZ, jhat]; ring
  have h3 : lenZ (toC u) * nfZ u = 1 := mul_inv_cancel₀ (lenZ_pos _).ne'
  rw [h1, met_eq, Complex.sub_re, Complex.re_ofReal_mul, Complex.add_re, Complex.add_re]
  linear_combination (-(T.y * nfZ u * ((toC v 0 * star (toC w 0)).re +
    (toC v 1 * star (toC w 1)).re + (toC v 2 * star (toC w 2)).re))) * h3

end QOU.Eightfold.ButruilleNK.Twistor
