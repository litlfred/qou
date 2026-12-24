import QOU.Transcendental.MathlibExt.DilogPartBBranchPointSum
import MathlibExt.QuadraticIrrationalBadlyApproximable

/-!
# `DilogPartBBranchPointLimit`, step 1 of 14: `wp1_bulkTerm_tendsto_zero`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_bulkTerm_tendsto_zero
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum

open Filter Topology _root_.QPochhammer

/-- **The always-vanishing bulk term.**  For `0 < x` and a scaling with
    `x·qⁿ < 1` (so `qⁿ < 1/x` is bounded) and `q → 1⁺`, the second error term
    `(q−1)·qⁿ·(−log(1−x))` tends to `0` — it carries no branch-point singularity,
    only the vanishing width `q−1` times a bounded factor. -/
theorem wp1_bulkTerm_tendsto_zero {x : ℝ} (hx0 : 0 < x)
    {q : ℕ → ℝ} {n : ℕ → ℕ} (hq1 : ∀ j, 1 < q j)
    (hqlim : Tendsto q atTop (𝓝 1)) (hbelow : ∀ j, x * (q j) ^ (n j) < 1) :
    Tendsto (fun j => (q j - 1) * (q j) ^ (n j) * (-Real.log (1 - x * 1))) atTop (𝓝 0) := by
  have hq1sub : Tendsto (fun j => q j - 1) atTop (𝓝 0) := by
    simpa using hqlim.sub_const 1
  have hg : Tendsto (fun j => (q j - 1) * ((1 / x) * |Real.log (1 - x * 1)|)) atTop (𝓝 0) := by
    simpa using hq1sub.mul_const ((1 / x) * |Real.log (1 - x * 1)|)
  refine squeeze_zero_norm (fun j => ?_) hg
  have hqj0 : 0 ≤ q j - 1 := by linarith [hq1 j]
  have hqpos : 0 < q j := by linarith [hq1 j]
  have hqn0 : 0 < (q j) ^ (n j) := pow_pos hqpos _
  have hqnle : (q j) ^ (n j) ≤ 1 / x := by
    rw [le_div_iff₀ hx0]; nlinarith [hbelow j]
  rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg hqj0, abs_of_pos hqn0, abs_neg]
  have hlog0 : 0 ≤ |Real.log (1 - x * 1)| := abs_nonneg _
  calc (q j - 1) * (q j) ^ (n j) * |Real.log (1 - x * 1)|
      = (q j - 1) * |Real.log (1 - x * 1)| * (q j) ^ (n j) := by ring
    _ ≤ (q j - 1) * |Real.log (1 - x * 1)| * (1 / x) := by
        gcongr
    _ = (q j - 1) * ((1 / x) * |Real.log (1 - x * 1)|) := by ring

end QOU.Archimedean
