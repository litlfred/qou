import QOU.Transcendental.MassTheory.KnotRateRelations.IrrationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

/-!
# `KnotRateRelations`, step 4 of 7: `fig8_linear_relation_iff_rate`

Split from `QOU.Transcendental.MassTheory.KnotRateRelations` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KnotRateRelations.lean`, which holds step 1.

Archimedean step: T2 fig8_linear_relation_iff_rate
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

/-! ## 4₁: unconditional -/

open QOU.Knot.FigureEightVolume in
/-- **4₁, exact.** `a + bπ + c·Vol(4₁) = 0` iff the folded-tetrahedra tower grows at the
circle-only rate `−a/c − (b/c)π`. -/
theorem fig8_linear_relation_iff_rate {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 ↔
      Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N)) atTop
        (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) :=
  linear_relation_iff_tendsto tendsto_log_kashaev_vol hc

end QOU.Archimedean.KnotRateRelations
