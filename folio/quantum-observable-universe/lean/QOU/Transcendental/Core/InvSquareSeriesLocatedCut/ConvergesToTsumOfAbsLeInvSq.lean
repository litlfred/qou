import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.AbsPartialSubTsumLe
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut

/-!
# `InvSquareSeriesLocatedCut`, step 4 of 11: `convergesTo_tsum_of_abs_le_inv_sq`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 convergesTo_tsum_of_abs_le_inv_sq
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)

include hf

/-- **An inverse-square series is a located cut.** The sequence cut of the
partial sums is located and contains the sum; modulus `N > 2/ε`. -/
theorem convergesTo_tsum_of_abs_le_inv_sq :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, f k) (∑' k, f k) :=
  convergesTo_of_rate (abs_partial_sub_tsum_le hf)

end QOU.Transcendental.InvSquareSeriesLocatedCut
