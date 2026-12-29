import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.FormLine

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 6 of 11: `form_torus`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.form_torus`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- A symmetric form of `ℝ⁶` that the torus preserves is diagonal. -/
theorem form_torus {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} (hs : ∀ v w, B v w = B w v)
    (hB : ∀ g ∈ torusSU3, ∀ v w,
      B (fderiv ℝ (charted.move g) 0 v) (fderiv ℝ (charted.move g) 0 w) = B v w) :
    ∃ x y z : ℝ, ∀ p q r v w, B v w = metE ⟨x, y, z, p, q, r⟩ 0 v w := by
  have m1 : (![-1, -1, 1] : C3) ∈
      ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) := Or.inl rfl
  have m2 : (![1, -1, -1] : C3) ∈
      ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) := Or.inr (Or.inl rfl)
  have m3 : (![Complex.I, -Complex.I, -1] : C3) ∈
      ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) :=
    Or.inr (Or.inr (Or.inl rfl))
  have m4 : (![-Complex.I, -1, -Complex.I] : C3) ∈
      ({![-1, -1, 1], ![1, -1, -1], ![Complex.I, -Complex.I, -1],
      ![-Complex.I, -1, -Complex.I]} : Set C3) :=
    Or.inr (Or.inr (Or.inr rfl))
  have o02 (z w : ℂ) : B (inC 0 z) (inC 2 w) = 0 := form_off (form_val hB m1 rfl rfl z w)
  have o12 (z w : ℂ) : B (inC 1 z) (inC 2 w) = 0 := form_off (form_val hB m1 rfl rfl z w)
  have o10 (z w : ℂ) : B (inC 1 z) (inC 0 w) = 0 := form_off (form_val hB m2 rfl rfl z w)
  have d0 := form_line hs (i := 0) (Or.inl rfl) (form_val hB m3 rfl rfl)
  have d1 := form_line hs (i := 1) (Or.inr rfl) (form_val hB m3 rfl rfl)
  have d2 := form_line hs (i := 2) (Or.inr rfl) (form_val hB m4 rfl rfl)
  refine ⟨B (inC 0 1) (inC 0 1), B (inC 1 1) (inC 1 1), B (inC 2 1) (inC 2 1),
    fun p q r v w => ?_⟩
  rw [met_zero]
  dsimp only
  rw [← d0, ← d1, ← d2]
  conv_lhs => rw [sum_inC v, sum_inC w]
  simp only [map_add, ContinuousLinearMap.add_apply, o02, o12, o10, hs (inC 0 _) (inC 1 _),
    hs (inC 2 _) (inC 0 _), hs (inC 2 _) (inC 1 _), add_zero, zero_add]

end QOU.Eightfold.ButruilleNK.Flag
