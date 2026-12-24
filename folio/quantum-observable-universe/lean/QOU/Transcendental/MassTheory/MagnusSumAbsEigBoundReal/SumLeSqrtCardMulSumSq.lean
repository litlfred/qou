import QOU.MassTheory.MagnusSumAbsEigBound
import Mathlib.Data.Real.Sqrt

/-!
# `MagnusSumAbsEigBoundReal`, step 1 of 3: `sum_le_sqrt_card_mul_sum_sq`

Split from `QOU.Transcendental.MassTheory.MagnusSumAbsEigBoundReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MagnusSumAbsEigBoundReal.lean`.

Archimedean step: T3 sum_le_sqrt_card_mul_sum_sq
-/

namespace QOU.MassTheory

open Finset BigOperators

variable {ι : Type*} [Fintype ι]

/-- Cauchy–Schwarz at `ℝ`: `Σ aᵢ ≤ √(card ι · Σ aᵢ²)`. -/
theorem sum_le_sqrt_card_mul_sum_sq (a : ι → ℝ) (ha : ∀ i, 0 ≤ a i) :
    ∑ i, a i ≤ Real.sqrt (Fintype.card ι * ∑ i, (a i) ^ 2) :=
  sum_le_of_sq_eq_card_mul_sum_sq a ha _ (Real.sqrt_nonneg _)
    (Real.sq_sqrt (by positivity))

end QOU.MassTheory
