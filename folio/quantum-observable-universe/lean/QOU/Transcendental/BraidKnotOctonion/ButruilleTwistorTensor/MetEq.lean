import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffVeC

/-!
# The invariant tensors of the twistor space, step 7 of 29: `met_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.met_eq`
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

/-- The flat metric of `ℝ⁶`. -/
noncomputable def flatE : E6 →L[ℝ] E6 →L[ℝ] ℝ := sqL (prC 0 1) + sqL (prC 2 3) + sqL (prC 4 5)

/-- The invariant metric with the weights `x` and `y`. -/
noncomputable def metE (u : E6) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (T.y * nfZ u) • flatE - (T.y * (nfZ u * nfZ u)) • sqL (kaL u) +
    ((T.x - T.y) * (nfZ u * nfZ u)) • sqL (thL u)

theorem met_eq (u v w : E6) : metE T u v w = T.y * nfZ u *
      ((toC v 0 * star (toC w 0)).re + (toC v 1 * star (toC w 1)).re +
        (toC v 2 * star (toC w 2)).re) -
      T.y * (nfZ u * nfZ u) * (kaL u v * star (kaL u w)).re +
      (T.x - T.y) * (nfZ u * nfZ u) * (thL u v * star (thL u w)).re := by
  rw [← sqL_apply (kaL u), ← sqL_apply (thL u)]
  change T.y * nfZ u * (sqL (prC 0 1) v w + sqL (prC 2 3) v w + sqL (prC 4 5) v w) - _ + _ = _
  rw [sqL_apply, sqL_apply, sqL_apply]; rfl

end QOU.Eightfold.ButruilleNK.Twistor
