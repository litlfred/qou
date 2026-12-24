import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum.IntegralOneToCEqLiTwoSub

/-!
# `DilogPartBBranchPointSum`, step 12 of 13: `error_up_eq`

Split from `QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointSum.lean`.

Archimedean step: T1 error_up_eq
-/

namespace DilogPartBBranchPointSum
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory Filter Topology

/-- **V3 brick 3f — the error decomposition.**  The `riemann_error_bound_up`
    majorant factors exactly as a boundary log-term minus a manifestly-vanishing
    term:
    `qⁿ(q−1)(h(qⁿ)−h(1)) = (q−1)·(−log(1−xqⁿ)) − (q−1)·qⁿ·(−log(1−x))`,
    using `qⁿ·h(qⁿ) = −log(1−xqⁿ)`.  The second term `→ 0` (since `qⁿ ≤ 1/x` is
    bounded and `q−1 → 0`), so the whole W-P1 error reduces to the single
    boundary limit `(q−1)·log(1−xqⁿ) → 0`. -/
theorem error_up_eq {x q : ℝ} (n : ℕ) (hqn : q ^ n ≠ 0) :
    q ^ n * (q - 1) * ((-Real.log (1 - x * q ^ n) / q ^ n) - (-Real.log (1 - x * 1) / 1))
      = (q - 1) * (-Real.log (1 - x * q ^ n))
        - (q - 1) * q ^ n * (-Real.log (1 - x * 1)) := by
  field_simp

end DilogPartBBranchPointSum
