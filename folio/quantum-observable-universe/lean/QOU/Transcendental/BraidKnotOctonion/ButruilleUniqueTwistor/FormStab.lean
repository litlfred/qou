import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor.FormVal

/-!
# The invariant nearly Kähler structure of `Sp(2)/U(1)Sp(1)` is unique, step 2 of 7: `form_stab`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueTwistor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.form_stab`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology

open MathlibExt.TwistorFrame

open MathlibExt.FlagFrame (funext3)

open Flag (C3 ofC toC inC ofCL toCL toC_ofC ofC_toC toC_zero toC_neg toC_inj toC_inC sum_inC
  sq_unit unit_sign form_line form_off planar_map)

/-- A symmetric form of `ℝ⁶` that the stabiliser preserves belongs to the family. -/
theorem form_stab {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} (hs : ∀ v w, B v w = B w v)
    (hB : ∀ g ∈ U1Sp1, ∀ v w,
      B (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = B v w) :
    ∃ x y : ℝ, ∀ p q v w, B v w = metE ⟨x, y, p, q⟩ 0 v w := by
  obtain ⟨m1, m2, m3, m4⟩ := factors_mem
  have o02 (z w : ℂ) : B (inC 0 z) (inC 2 w) = 0 := form_off (form_val hB m1 rfl rfl z w)
  have o12 (z w : ℂ) : B (inC 1 z) (inC 2 w) = 0 := form_off (form_val hB m1 rfl rfl z w)
  have o10 (z w : ℂ) : B (inC 1 z) (inC 0 w) = 0 := form_off (form_val hB m2 rfl rfl z w)
  have d0 := form_line hs (i := 0) (Or.inl rfl) (form_val hB m4 rfl rfl)
  have d1 := form_line hs (i := 1) (Or.inl rfl) (form_val hB m3 rfl rfl)
  have d2 := form_line hs (i := 2) (Or.inr rfl) (form_val hB m3 rfl rfl)
  have e : B (inC 2 1) (inC 2 1) = B (inC 1 1) (inC 1 1) := by
    obtain ⟨g, hg, h⟩ := exists_swap
    have h1 := hB g hg (inC 1 1) (inC 1 1)
    rwa [(h 1).2.1] at h1
  refine ⟨B (inC 0 1) (inC 0 1), B (inC 1 1) (inC 1 1), fun p q v w => ?_⟩
  rw [met_zero]
  dsimp only
  rw [mul_add, ← d0, ← d1, ← e, ← d2]
  conv_lhs => rw [sum_inC v, sum_inC w]
  simp only [map_add, ContinuousLinearMap.add_apply, o02, o12, o10, hs (inC 0 _) (inC 1 _),
    hs (inC 2 _) (inC 0 _), hs (inC 2 _) (inC 1 _), add_zero, zero_add, add_assoc]

end QOU.Eightfold.ButruilleNK.Twistor
