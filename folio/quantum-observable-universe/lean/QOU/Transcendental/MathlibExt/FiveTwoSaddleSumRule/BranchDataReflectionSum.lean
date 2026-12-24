import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.SumReflectionOfBranch

/-!
# The `5₂` branch data and the reflection sum, both parts together

LaTeX: `\label{prop:five-two-branch-data-reflection-sum}`

Archimedean step: T1 `branch_data_reflection_sum`
-/

namespace FiveTwo
open Complex

/-- **The branch integers and the reflection sum.** Every `y ≠ 0, 1` with `y² = (1-y)³` has an
integer `k` with `2 log y - 3 log(1-y) = 2πi k`; and for any function with the reflection
identity and any three numbers with such integers `ε`, the sum of the reflected values. -/
theorem branch_data_reflection_sum :
    (∀ y : ℂ, y ≠ 0 → 1 - y ≠ 0 → y ^ 2 = (1 - y) ^ 3 →
      ∃ k : ℤ, 2 * Complex.log y - 3 * Complex.log (1 - y) = 2 * (Real.pi : ℂ) * I * k) ∧
    (∀ (Li : ℂ → ℂ) (y : Fin 3 → ℂ) (ε : Fin 3 → ℤ),
      (∀ z : ℂ, Li z + Li (1 - z)
        = (Real.pi : ℂ) ^ 2 / 6 - Complex.log z * Complex.log (1 - z)) →
      (∀ j, 2 * Complex.log (y j) - 3 * Complex.log (1 - y j)
        = 2 * (Real.pi : ℂ) * I * ε j) →
      (∑ j, Li (y j)) + (∑ j, Li (1 - y j))
        = (Real.pi : ℂ) ^ 2 / 2 - (2 / 3) * ∑ j, Complex.log (y j) ^ 2
          + (2 * (Real.pi : ℂ) * I / 3) * ∑ j, (ε j : ℂ) * Complex.log (y j)) := by
  refine ⟨fun y h0 h1 h => ?_, fun Li y ε hr hb => sum_reflection_of_branch Li y _ hr hb⟩
  obtain ⟨k, hk⟩ := branch_data_of_cubic h0 h1 h
  exact ⟨k, by rw [hk]; ring⟩

end FiveTwo
