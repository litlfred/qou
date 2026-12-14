import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.ExpBranchEqOne

/-!
# `FiveTwoSaddleSumRule`, step 2 of 6: `branch_data_of_cubic`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoSaddleSumRule.lean`.

Archimedean step: T1 branch_data_of_cubic
-/

namespace FiveTwo
open Complex

/-- **The branch data of the 5₂ cubic, derived.**

Every root of `y² = (1−y)³` satisfies `2·log y − 3·log(1−y) = k·(2πi)` for some
integer `k`. Numerically `k = (+1, −1, 0)` at the three 5₂ roots, and this is
the sole source of the `π²` in the sum rule.

This discharges the `hbranch` hypothesis of `sum_reflection_of_branch` from the
cubic alone — no dilogarithm, no analytic input. -/
theorem branch_data_of_cubic {y : ℂ} (hy : y ≠ 0) (hy1 : (1 : ℂ) - y ≠ 0)
    (h : y ^ 2 = (1 - y) ^ 3) :
    ∃ k : ℤ, 2 * Complex.log y - 3 * Complex.log (1 - y)
      = k * (2 * (Real.pi : ℂ) * I) := by
  have hexp := exp_branch_eq_one hy hy1 h
  rwa [Complex.exp_eq_one_iff] at hexp

end FiveTwo
