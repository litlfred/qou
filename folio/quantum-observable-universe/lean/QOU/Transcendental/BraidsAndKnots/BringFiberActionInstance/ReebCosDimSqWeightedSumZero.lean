import QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance.S5So3FiberActionUnconditional

/-!
# `BringFiberActionInstance`, step 2 of 2: `reebCos_dim_sq_weighted_sum_zero`

Split from `QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance` so that each module carries one archimedean step.
The file's overview is in `BringFiberActionInstance.lean`. Statement and proof unchanged.

Archimedean step: T3 reebCos_dim_sq_weighted_sum_zero
-/

namespace QOU.BraidsAndKnots
open Real

/-- **Weighted character orthogonality on the 5-fold class (`uer8`).**
Weighting `reebCos l = χ_l(C₅)/dim_l` by `dim_l²` across the five irreps of `A₅`
(`1, 3, 3, 4, 5`) recovers the column orthogonality relation `∑_l dim_l · χ_l(C₅) = 0`. -/
theorem reebCos_dim_sq_weighted_sum_zero :
    (1 : ℝ) ^ 2 * reebCos .A + (3 : ℝ) ^ 2 * reebCos .T₁ +
      (3 : ℝ) ^ 2 * reebCos .T₂ + (4 : ℝ) ^ 2 * reebCos .G +
      (5 : ℝ) ^ 2 * reebCos .H = 0 := by
  have hA : reebCos .A = 1 := rfl
  have hH : reebCos .H = 0 := rfl
  dsimp [reebCos]
  ring

end QOU.BraidsAndKnots
