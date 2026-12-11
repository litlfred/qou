import QOU.Transcendental.MassTheory.MagnusSumAbsEigBoundReal.SumLeSqrtCardMulOfSqLe

/-!
# The bound on `Σ|eig(M_λ)|` at `ℝ` (Transcendental companion)

Split from `QOU.MassTheory.MagnusSumAbsEigBound` (bean `qou-dk7p`). That file states the
Cauchy–Schwarz step over an arbitrary ordered field with the square root as a ring symbol `s`,
`0 ≤ s`, `s² = x`. This file instantiates `s := Real.sqrt x` and keeps the original `ℝ` names.

The earlier steps of this file are a chain of modules under `MagnusSumAbsEigBoundReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 sum_const_eq_sqrt_card_mul_sum_sq
-/

namespace QOU.MassTheory

open Finset BigOperators

variable {ι : Type*} [Fintype ι]
/-- Tightness at uniform modulus, at `ℝ`. -/
theorem sum_const_eq_sqrt_card_mul_sum_sq (c : ℝ) (hc : 0 ≤ c) :
    (∑ _i : ι, c) = Real.sqrt (Fintype.card ι * ∑ _i : ι, c ^ 2) :=
  sum_const_eq_of_sq_eq_card_mul_sum_sq c hc _ (Real.sqrt_nonneg _)
    (Real.sq_sqrt (by positivity))

end QOU.MassTheory
