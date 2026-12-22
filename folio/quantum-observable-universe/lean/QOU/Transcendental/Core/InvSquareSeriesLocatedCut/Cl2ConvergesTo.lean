import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.AbsCl2TermLe
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller

/-!
# `InvSquareSeriesLocatedCut`, step 6 of 11: `Cl_2_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Cl_2_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- **`Cl₂ θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem Cl_2_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.sin ((k + 1) * θ) / ((k : ℝ) + 1) ^ 2)
      (ClausenFunctionMathlibFiller.Cl_2 θ) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_cl2Term_le θ)

end QOU.Transcendental.InvSquareSeriesLocatedCut
