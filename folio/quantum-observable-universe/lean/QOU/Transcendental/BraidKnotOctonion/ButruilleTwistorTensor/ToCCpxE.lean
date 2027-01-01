import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor.ContDiffMetE

/-!
# The invariant tensors of the twistor space, step 10 of 29: `toC_cpxE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.toC_cpxE`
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

/-- A complex component of the endomorphism. -/
noncomputable def cpxC (i : Fin 3) (u : E6) : E6 →L[ℝ] ℂ :=
  T.q • ![prC 0 1, prC 2 3, prC 4 5] i + ((nfZ u : ℂ) * veC u i * (T.p - T.q)) • thL u

/-- The invariant endomorphism with the factors `p` and `q`. -/
noncomputable def cpxE (u : E6) : E6 →L[ℝ] E6 :=
  inC 0 ∘L cpxC T 0 u + inC 1 ∘L cpxC T 1 u + inC 2 ∘L cpxC T 2 u

theorem toC_cpxE (u v : E6) (i : Fin 3) : toC (cpxE T u v) i = cpxC T i u v := by
  have h : toC (cpxE T u v) = ![cpxC T 0 u v, cpxC T 1 u v, cpxC T 2 u v] := by
    change toCL (ofCL _ + ofCL _ + ofCL _) = _
    rw [← map_add, ← map_add, toCL_apply, ofCL_apply, toC_ofC]
    refine funext3 ?_ ?_ ?_ <;> simp
  rw [h]; fin_cases i <;> rfl

end QOU.Eightfold.ButruilleNK.Twistor
