import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.SummableOfAbsLeInvSq
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut

/-!
# `InvSquareSeriesLocatedCut`, step 3 of 11: `abs_partial_sub_tsum_le`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_partial_sub_tsum_le
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)

include hf

/-- **The rate.** `|∑_{k<n} f k − ∑' k, f k| ≤ 2/(n+1)`. -/
theorem abs_partial_sub_tsum_le (n : ℕ) :
    |(∑ k ∈ Finset.range n, f k) - ∑' k, f k| ≤ 2 / ((n : ℝ) + 1) := by
  have hsplit := (summable_of_abs_le_inv_sq hf).sum_add_tsum_nat_add n
  have hb : ∀ i : ℕ, ‖f (i + n)‖
      ≤ 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ) := by
    intro i
    rw [Real.norm_eq_abs]
    exact (hf (i + n)).trans (inv_sq_le_telescope _ (by positivity))
  have hnorm : Summable (fun i : ℕ => ‖f (i + n)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb (hasSum_telescope_from n).summable
  rw [← hsplit, sub_add_cancel_left, abs_neg]
  calc |∑' i : ℕ, f (i + n)|
      = ‖∑' i : ℕ, f (i + n)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖f (i + n)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ)) :=
        Summable.tsum_le_tsum hb hnorm (hasSum_telescope_from n).summable
    _ = 2 / ((n : ℝ) + 1) := (hasSum_telescope_from n).tsum_eq

end QOU.Transcendental.InvSquareSeriesLocatedCut
