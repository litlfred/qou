import QOU.Nuclear.TensorCouplingCannotUnbindSinglet
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# 2×2 interlacing with `Real.sqrt` (Transcendental companion)

Split from `QOU.Nuclear.TensorCouplingCannotUnbindSinglet` (bean `qou-dk7p`). That
file states part (B) with the square root a symbol `s`. This file sets
`s := √(((a − b)/2)² + t²)`.

Per-theorem strangler (shard S1-nuclear): the facts about `lowerEigen` are the generic
`lowerEigenOf_*` lemmas at that square root, fed `Real.sqrt_nonneg _` and `sq_sqrt_disc a b t`
(e.g. `lowerEigenOf_lt_left_of_ne ht (Real.sqrt_nonneg _) (sq_sqrt_disc a b t)`). The named
copies (`lowerEigen_is_eigenvalue`, `lowerEigen_le_left`, `lowerEigen_lt_left_of_ne`,
`lowerEigen_lt_right_of_ne`) are in the fsh-guts bin.

Archimedean step: T2 sq_sqrt_disc
-/

namespace QOU.QBeta.TensorCouplingSinglet

/-- The lower eigenvalue of the real symmetric block `[[a, t], [t, b]]`. -/
noncomputable def lowerEigen (a b t : ℝ) : ℝ :=
  lowerEigenOf a b (Real.sqrt (((a - b) / 2) ^ 2 + t ^ 2))

theorem sq_sqrt_disc (a b t : ℝ) :
    Real.sqrt (((a - b) / 2) ^ 2 + t ^ 2) ^ 2 = ((a - b) / 2) ^ 2 + t ^ 2 :=
  Real.sq_sqrt (by positivity)

end QOU.QBeta.TensorCouplingSinglet
