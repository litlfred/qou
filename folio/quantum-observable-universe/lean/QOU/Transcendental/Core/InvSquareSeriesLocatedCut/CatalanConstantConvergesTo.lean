import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.CatalanDirichletSeriesConvergesTo
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# `InvSquareSeriesLocatedCut`, step 10 of 11: `catalanConstant_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 catalanConstant_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- The same rate for the copy `catalanConstant` in the volume-irrationality
statements. -/
theorem catalanConstant_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (2 * (k : ℝ) + 1) ^ 2)
      QOU.Transcendental.Volumes.catalanConstant :=
  convergesTo_tsum_of_abs_le_inv_sq abs_catalanTerm_le

end QOU.Transcendental.InvSquareSeriesLocatedCut
