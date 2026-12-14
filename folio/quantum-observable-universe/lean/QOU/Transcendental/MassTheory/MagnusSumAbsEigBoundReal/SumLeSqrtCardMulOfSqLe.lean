import QOU.Transcendental.MassTheory.MagnusSumAbsEigBoundReal.SumLeSqrtCardMulSumSq

/-!
# `MagnusSumAbsEigBoundReal`, step 2 of 3: `sum_le_sqrt_card_mul_of_sq_le`

Split from `QOU.Transcendental.MassTheory.MagnusSumAbsEigBoundReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MagnusSumAbsEigBoundReal.lean`.

Archimedean step: T3 sum_le_sqrt_card_mul_of_sq_le
-/

namespace QOU.MassTheory

open Finset BigOperators

variable {ι : Type*} [Fintype ι]
/-- The composed bound `(B)` at `ℝ`. -/
theorem sum_le_sqrt_card_mul_of_sq_le (a : ι → ℝ) (ha : ∀ i, 0 ≤ a i) (F : ℝ)
    (hF : ∑ i, (a i) ^ 2 ≤ F) :
    ∑ i, a i ≤ Real.sqrt (Fintype.card ι * F) := by
  have hF0 : 0 ≤ F := le_trans (Finset.sum_nonneg fun i _ => sq_nonneg (a i)) hF
  exact sum_le_of_sq_eq_card_mul_of_sq_le a ha F hF _ (Real.sqrt_nonneg _)
    (Real.sq_sqrt (by positivity))

end QOU.MassTheory
