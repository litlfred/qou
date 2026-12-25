import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.LiTwoConvergesTo
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture

/-!
# `InvSquareSeriesLocatedCut`, step 8 of 11: `catalanG_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 catalanG_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- **Catalan's `G` is a located cut, by the rate `2/(n+1)`.** -/
theorem catalanG_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * k + 1) ^ 2)
      QOU.Knot.WhiteheadVC.catalanG :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

end QOU.Transcendental.InvSquareSeriesLocatedCut
