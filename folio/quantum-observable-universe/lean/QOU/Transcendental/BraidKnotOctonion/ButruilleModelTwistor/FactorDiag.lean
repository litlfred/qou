import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.ToCFderivDiag

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 8 of 10: `factor_diag`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.factor_diag`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

/-- The elements of the stabiliser that act by a factor on each complex line. -/
theorem factor_diag {u z : ℂ} (hu : u * star u = 1) (h : z * star z = 1) {f : C3}
    (hf : f = ![star u * star u, star u * z, star u * star z]) : ∃ g ∈ U1Sp1, ∀ i w,
      fderiv ℝ (charted.move g) 0 (inC i w) = inC i (f i * w) := by
  have h' : z * star z + 0 * star 0 = 1 := by rw [h, zero_mul, add_zero]
  refine ⟨diagSp u z 0 hu h', diagSp_mem hu h', fun i w => toC_inj ?_⟩
  rw [toC_fderiv_diag, toC_inC, toC_inC, hf]
  fin_cases i <;> refine funext3 ?_ ?_ ?_ <;> simp [mul_assoc]

end QOU.Eightfold.ButruilleNK.Twistor
