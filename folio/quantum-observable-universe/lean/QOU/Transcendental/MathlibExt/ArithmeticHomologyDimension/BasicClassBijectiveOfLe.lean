import QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension.FinrankHomologyOfBasicForms

/-!
# The dimension of the rational homology of arithmetic groups, step 2 of 3: `basicClass_bijective_of_le`

The overview is in `QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension`.

Archimedean step: T3 `GeneralLinear.basicClass_bijective_of_le`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology NumberField Module

variable {K : Type} [Field K] [NumberField K] {N : ℕ} {Γ : Subgroup (GLK K (Fin N))}

/-- The basic forms give the cohomology, with a uniform bound for the range. -/
theorem basicClass_bijective_of_le (hΓ : Γ.Commensurable (integerGroup K (Fin N))) {q : ℕ}
    (hN : 16 * (q + 1) + 2 ≤ N) :
    Function.Bijective (basicClass ℝ hΓ q) := by
  obtain ⟨N, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  have hr := stable_range (fun w : Places K => finrank ℝ (PlaceField w))
    (finrank_pos (R := ℚ) (M := K)) hN
  exact stable_classes_bijective ℝ hΓ hr.1 hr.2

end MathlibExt.GeneralLinear
