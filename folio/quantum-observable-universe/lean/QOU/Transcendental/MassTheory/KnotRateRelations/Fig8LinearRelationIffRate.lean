import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.IrrationalIffTendsto

/-!
# `fig8_linear_relation_iff_rate`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 fig8_linear_relation_iff_rate
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

open QOU.Knot.FigureEightVolume in
/-- **4₁, exact.** `a + bπ + c·Vol(4₁) = 0` iff the folded-tetrahedra tower grows at the
circle-only rate `−a/c − (b/c)π`. -/
theorem fig8_linear_relation_iff_rate {a b c : ℚ} (hc : c ≠ 0) :
    (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 ↔
      Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N)) atTop
        (nhds (-(a : ℝ) / c - ((b : ℝ) / c) * π)) :=
  linear_relation_iff_tendsto tendsto_log_kashaev_vol hc

end QOU.Archimedean.KnotRateRelations
