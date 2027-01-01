import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.CutLimit
import QOU.Transcendental.Core.InvSquareRateLocatedCut
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit.PartialProductLogEqMseries
import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# Inverse-square series as located cuts, with an explicit rate: the archimedean step

The algebraic part of this module lives in `QOU.Core.InvSquareSeriesLocatedCut` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasSum_telescope_from` (kept with it, because their statements or proofs are analytic or use it: `summable_of_abs_le_inv_sq`, `abs_partial_sub_tsum_le`, `convergesTo_tsum_of_abs_le_inv_sq`, `abs_cl2Term_le`, `Cl_2_convergesTo`, `LiTwo_convergesTo`, `catalanG_convergesTo`, `catalanDirichletSeries_convergesTo`, `catalanConstant_convergesTo`, `clausenPiThird_convergesTo`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 hasSum_telescope_from

Archimedean step: T3 `hasSum_telescope_from`. The remaining 10 statement(s) of this file are one per module in the `InvSquareSeriesLocatedCut/` chain; import `QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo` for all of them.
-/

namespace QOU.Transcendental.InvSquareSeriesLocatedCut

open QOU.Core.LawvereCut QOU.Core.CutLimit

/-- The telescoping majorant sums to `2/(n+1)` from index `n` on. -/
theorem hasSum_telescope_from (n : ℕ) :
    HasSum (fun i : ℕ => 2 / ((i + n : ℕ) + 1 : ℝ) - 2 / ((i + n : ℕ) + 2 : ℝ))
      (2 / ((n : ℝ) + 1)) :=
  InvSquareRateLocatedCut.hasSum_telescope_from n

section General

variable {f : ℕ → ℝ} (hf : ∀ k : ℕ, |f k| ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

end General

end QOU.Transcendental.InvSquareSeriesLocatedCut
