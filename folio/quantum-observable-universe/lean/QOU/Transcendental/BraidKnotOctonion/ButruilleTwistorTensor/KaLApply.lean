import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ThLApply

/-!
# The invariant tensors of the twistor space, step 3 of 29: `kaL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.kaL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

/-- The product with `Z` as a real linear map. -/
noncomputable def kaL (u : E6) : E6 →L[ℝ] ℂ :=
  star (toC u 0) • prC 0 1 + (star (toC u 1) • prC 2 3 + star (toC u 2) • prC 4 5)

theorem kaL_apply (u v : E6) : kaL u v = om (dZ (toC v)) (jhat (ptZ (toC u))) := by
  change star (toC u 0) * toC v 0 + (star (toC u 1) * toC v 1 + star (toC u 2) * toC v 2) = _
  simp [om, dZ, jhat, ptZ]; ring

end QOU.Eightfold.ButruilleNK.Twistor
