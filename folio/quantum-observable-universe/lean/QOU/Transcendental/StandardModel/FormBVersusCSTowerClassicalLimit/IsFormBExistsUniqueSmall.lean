import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.FormAIffFormBAtOne

/-!
# `FormBVersusCSTowerClassicalLimit`, step 9 of 13: `isFormB_existsUnique_small`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 isFormB_existsUnique_small
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- The Form-A/B equation at `q > 0` in the shape of `IsFormB`. -/
theorem isFormB_existsUnique_small (T c q : ℝ) (hT : 0 < T) (hq : 0 < q)
    (h2 : 2 * (c * hecke q ^ 2) ≤ T + zeroMode) :
    ∃! α, α ∈ Set.Ioc 0 (1 / (T + zeroMode)) ∧ IsFormB T c q α := by
  have hS : 0 < T + zeroMode := by have := zeroMode_pos; linarith
  have hH : 0 < formBH q := by unfold formBH; have := Real.pi_pos; positivity
  obtain ⟨α, hα, huniq⟩ := formB_existsUnique_small _ _ _ hS hH h2
  refine ⟨α, ⟨hα.1, by unfold IsFormB; rw [hα.2]⟩, ?_⟩
  rintro β ⟨hβ1, hβ2⟩
  exact huniq β ⟨hβ1, by unfold IsFormB at hβ2; rw [hβ2]⟩

end
end QOU.AlphaEM.ClassicalLimit
