import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.LineVeC

/-!
# The invariant tensors of the twistor space, step 28 of 29: `fderiv_metE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.fderiv_metE`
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

variable (X : E6)

/-- **The first derivative of the metric** at the base point. -/
theorem fderiv_metE (v w : E6) : fderiv ℝ (metE T) 0 X v w = (T.x - T.y) *
    ((toC X 1 * toC v 2 - toC X 2 * toC v 1) * star (toC w 0) +
      toC v 0 * star (toC X 1 * toC w 2 - toC X 2 * toC w 1)).re := by
  have h1 := line_fderiv X (contDiff_metE T)
  have h2 : HasDerivAt (fun t : ℝ => metE T (0 + t • X) v w) (fderiv ℝ (metE T) 0 X v w) 0 :=
    ((h1.clm_apply (hasDerivAt_const 0 v)).clm_apply (hasDerivAt_const 0 w)).congr_deriv (by simp)
  simp only [met_eq] at h2
  have n := line_nfZ X
  have h3 := (((n.const_mul T.y).mul_const ((toC v 0 * star (toC w 0)).re +
    (toC v 1 * star (toC w 1)).re + (toC v 2 * star (toC w 2)).re)).sub
    (((n.mul n).const_mul T.y).mul (line_re (line_kaL X v) (line_kaL X w)))).add
    (((n.mul n).const_mul (T.x - T.y)).mul (line_re (line_thL X v) (line_thL X w)))
  refine (h2.unique h3).trans ?_
  simp only [Pi.mul_apply, base_line, thL_zero, kaL_zero, nfZ_zero]
  simp

end QOU.Eightfold.ButruilleNK.Twistor
