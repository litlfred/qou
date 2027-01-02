import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffKaL

/-!
# The invariant tensors of the twistor space, step 6 of 29: `contDiff_veC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.contDiff_veC`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC prC inC ofCL toCL toC_ofC ofC_toC toC_zero contDiff_toC contDiff_star
  contDiff_csmul line_toC toCL_apply ofCL_apply sqL sqL_apply contDiff_sqL re_factor cast_normSq
  inv_of_mul toC_inj toC_neg sq_unit re_self line_star line_normSq line_cast line_re line_fderiv
  base_line)

/-- The components of the vertical vector. -/
noncomputable def veC (u : E6) : C3 := vert (toC u)

theorem contDiff_veC (i : Fin 3) : ContDiff ℝ ∞ fun u => veC u i := by
  have s (j : Fin 3) := contDiff_star (contDiff_toC j)
  fin_cases i
  · exact contDiff_const.add ((s 0).mul (contDiff_toC 0))
  · exact (s 2).neg.add ((s 0).mul (contDiff_toC 1))
  · exact (s 1).add ((s 0).mul (contDiff_toC 2))

end QOU.Eightfold.ButruilleNK.Twistor
