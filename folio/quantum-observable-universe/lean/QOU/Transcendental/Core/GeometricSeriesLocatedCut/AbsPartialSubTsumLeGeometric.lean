import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit

/-!
# `GeometricSeriesLocatedCut`, step 2 of 3: `abs_partial_sub_tsum_le_geometric`

Split from `QOU.Transcendental.Core.GeometricSeriesLocatedCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GeometricSeriesLocatedCut.lean`, which holds step 1.

Archimedean step: T2 abs_partial_sub_tsum_le_geometric
-/

set_option autoImplicit false
namespace QOU.Transcendental.GeometricSeriesLocatedCut
open QOU.Core.CutLimit
variable {f : ℕ → ℝ} {C r : ℝ}

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ C·rⁿ/(1 − r)`. -/
theorem abs_partial_sub_tsum_le_geometric (hr0 : 0 ≤ r) (hr : r < 1)
    (h : ∀ m : ℕ, |f m| ≤ C * r ^ m) (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ C * r ^ n / (1 - r) := by
  have hsum := summable_of_abs_le_geometric hr0 hr h
  have hb : ∀ i : ℕ, ‖f (i + n)‖ ≤ C * r ^ n * r ^ i := by
    intro i
    rw [Real.norm_eq_abs]
    calc |f (i + n)| ≤ C * r ^ (i + n) := h _
      _ = C * r ^ n * r ^ i := by ring
  have hmaj : Summable (fun i : ℕ => C * r ^ n * r ^ i) :=
    (summable_geometric_of_lt_one hr0 hr).mul_left _
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmaj
  rw [← hsum.sum_add_tsum_nat_add n, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, C * r ^ n * r ^ i := Summable.tsum_le_tsum hb hnorm hmaj
    _ = C * r ^ n / (1 - r) := by
        rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr, div_eq_mul_inv]

end QOU.Transcendental.GeometricSeriesLocatedCut
