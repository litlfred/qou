import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart
import BraidKnotOctonion.TwistorParameters

/-!
# The invariant tensors of the twistor space, step 1 of 29: `contDiff_nfZ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_nfZ`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

/-- `1 / |Z|²`. -/
noncomputable def nfZ (u : E6) : ℝ := (lenZ (toC u))⁻¹

theorem contDiff_nfZ : ContDiff ℝ ∞ nfZ := contDiff_lenZ.inv fun u => (lenZ_pos (toC u)).ne'

end QOU.Eightfold.ButruilleNK.Twistor
