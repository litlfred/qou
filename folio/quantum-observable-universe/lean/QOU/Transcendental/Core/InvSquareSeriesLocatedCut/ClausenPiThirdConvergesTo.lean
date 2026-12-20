import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.CatalanConstantConvergesTo
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# `InvSquareSeriesLocatedCut`, step 11 of 11: `clausenPiThird_convergesTo`

Split from `QOU.Transcendental.Core.InvSquareSeriesLocatedCut` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausenPiThird_convergesTo
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- **`Cl₂(π/3)` (`clausenPiThird`) is a located cut, by the rate `2/(n+1)`.** -/
theorem clausenPiThird_convergesTo :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        Real.sin (((k : ℝ) + 1) * Real.pi / 3) / ((k : ℝ) + 1) ^ 2)
      QOU.Transcendental.Volumes.clausenPiThird := by
  refine convergesTo_tsum_of_abs_le_inv_sq fun k => ?_
  rw [mul_div_assoc]
  exact abs_cl2Term_le (Real.pi / 3) k

end QOU.Transcendental.InvSquareSeriesLocatedCut
