import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor.FactorDiag

/-!
# The homogeneous nearly Kähler manifold `ℂP³ = Sp(2)/U(1)Sp(1)`, step 9 of 10: `exists_factor`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.exists_factor`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  re_factor re_self sq_unit)

variable (T : Par)

theorem exists_factor : ∀ f ∈ factors, ∃ g ∈ U1Sp1, ∀ i w,
    fderiv ℝ (charted.move g) 0 (inC i w) = inC i (f i * w) := by
  rintro f (rfl | rfl | rfl | rfl)
  · exact factor_diag (u := -Complex.I) (z := Complex.I) (by simp) (by simp)
      (funext3 (by simp) (by simp) (by simp))
  · exact factor_diag (u := 1) (z := -1) (by simp) (by simp)
      (funext3 (by simp) (by simp) (by simp))
  · exact factor_diag (u := 1) (z := Complex.I) (by simp) (by simp)
      (funext3 (by simp) (by simp) (by simp))
  · obtain ⟨s, h1, h2⟩ := exists_root
    have h3 : star s * s = 1 := (mul_comm _ _).trans h2
    refine factor_diag (u := star s) (z := s) (by rw [star_star]; exact h3) h2 ?_
    rw [star_star, h1, h2]

end QOU.Eightfold.ButruilleNK.Twistor
