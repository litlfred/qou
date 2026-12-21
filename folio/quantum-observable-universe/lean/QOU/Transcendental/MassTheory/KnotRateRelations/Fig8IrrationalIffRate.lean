import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8LinearRelationIffRate
import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

/-!
# `KnotRateRelations`, step 5 of 7: `fig8_irrational_iff_rate`

Split from `QOU.Transcendental.MassTheory.KnotRateRelations` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KnotRateRelations.lean`, which holds step 1.

Archimedean step: T2 fig8_irrational_iff_rate
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

open QOU.Knot.FigureEightVolume in
/-- **4₁, exact.** `Vol(4₁)` is irrational iff the rate of the tower is not a rational number. -/
theorem fig8_irrational_iff_rate :
    Irrational VOL_4_1 ↔
      ¬ ∃ r : ℚ, Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N)) atTop
        (nhds (r : ℝ)) :=
  irrational_iff_tendsto tendsto_log_kashaev_vol

end QOU.Archimedean.KnotRateRelations
