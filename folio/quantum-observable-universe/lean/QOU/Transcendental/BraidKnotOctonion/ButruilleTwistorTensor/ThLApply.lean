import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffNfZ

/-!
# The invariant tensors of the twistor space, step 2 of 29: `thL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.thL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

/-- The form `theta` as a real linear map. -/
noncomputable def thL (u : E6) : E6 →L[ℝ] ℂ :=
  prC 0 1 + (toC u 1 • prC 4 5 - toC u 2 • prC 2 3)

theorem thL_apply (u v : E6) : thL u v = theta (toC u) (toC v) := rfl

end QOU.Eightfold.ButruilleNK.Twistor
