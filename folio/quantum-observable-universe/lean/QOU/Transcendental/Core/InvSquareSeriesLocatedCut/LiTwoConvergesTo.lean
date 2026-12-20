import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.Cl2ConvergesTo
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit

/-!
# `InvSquareSeriesLocatedCut`, step 7 of 11: `LiTwo_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 LiTwo_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- **`Li₂ x` is a located cut on `|x| ≤ 1`, by the rate `2/(n+1)`.** -/
theorem LiTwo_convergesTo {x : ℝ} (hx : |x| ≤ 1) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, x ^ (k + 1) / ((k : ℝ) + 1) ^ 2)
      (QPochhammer.LiTwo x) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_liTwoTerm_le hx)

end QOU.Transcendental.InvSquareSeriesLocatedCut
