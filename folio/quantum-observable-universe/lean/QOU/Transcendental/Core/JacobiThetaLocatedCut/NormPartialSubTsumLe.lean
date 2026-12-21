import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiThetaLocatedCut`, step 1 of 7: `norm_partial_sub_tsum_le`

Split from `QOU.Transcendental.Core.JacobiThetaLocatedCut` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 norm_partial_sub_tsum_le
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta

/-- **Geometric tail rate.** If `‖a (m + K)‖ ≤ r^m` for all `m`, with `0 ≤ r < 1`,
then for `n ≥ K` the `n`-th partial sum is within `r^{n−K}/(1−r)` of the sum. -/
theorem norm_partial_sub_tsum_le {a : ℕ → ℂ} {r : ℝ} {K : ℕ} (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, ‖a (m + K)‖ ≤ r ^ m) {n : ℕ} (hn : K ≤ n) :
    ‖(∑ k ∈ Finset.range n, a k) - ∑' k, a k‖ ≤ r ^ (n - K) / (1 - r) := by
  have hgeom : Summable (fun m : ℕ => r ^ m) := summable_geometric_of_lt_one hr0 hr
  have hsum : Summable a := by
    rw [← summable_norm_iff]
    exact (summable_nat_add_iff K).mp
      (Summable.of_nonneg_of_le (fun _ => norm_nonneg _) h hgeom)
  have hb : ∀ i : ℕ, ‖a (i + n)‖ ≤ r ^ (n - K) * r ^ i := by
    intro i
    have := h (i + (n - K))
    rw [show i + (n - K) + K = i + n by omega, pow_add] at this
    linarith [mul_comm (r ^ i) (r ^ (n - K))]
  have hmaj : Summable (fun i : ℕ => r ^ (n - K) * r ^ i) := hgeom.mul_left _
  have hnorm : Summable (fun i : ℕ => ‖a (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmaj
  rw [← hsum.sum_add_tsum_nat_add n, sub_add_cancel_left, norm_neg]
  calc ‖∑' i : ℕ, a (i + n)‖
      ≤ ∑' i : ℕ, ‖a (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, r ^ (n - K) * r ^ i := Summable.tsum_le_tsum hb hnorm hmaj
    _ = r ^ (n - K) / (1 - r) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, div_eq_mul_inv]
end QOU.Transcendental.JacobiThetaLocatedCut
