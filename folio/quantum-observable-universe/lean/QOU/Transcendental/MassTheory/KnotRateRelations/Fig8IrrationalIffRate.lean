import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.IrrationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.Fig8LinearRelationIffRate

/-!
# `fig8_irrational_iff_rate`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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

/-! ## 5₂: conditional on Ohtsuki (A) and the triangulation (D) -/

end QOU.Archimedean.KnotRateRelations
