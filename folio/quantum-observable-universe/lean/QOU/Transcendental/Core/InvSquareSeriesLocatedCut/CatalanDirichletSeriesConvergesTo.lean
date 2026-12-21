import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.CatalanGConvergesTo
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds

/-!
# `InvSquareSeriesLocatedCut`, step 9 of 11: `catalanDirichletSeries_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 catalanDirichletSeries_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- **The Wedderburn–Catalan bridge's copy of `G` is the same located cut.**
`catalanDirichletSeries` (`QOU/Transcendental/Confinement/WedderburnCatalanBridge`)
is the same alternating inverse-square series, so the same rate `2/(n+1)`
routes it (coev-routing, route (a)). -/
theorem catalanDirichletSeries_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * (k : ℝ) + 1) ^ 2)
      QOU.Interactions.WedderburnCatalanBridge.catalanDirichletSeries :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

end QOU.Transcendental.InvSquareSeriesLocatedCut
