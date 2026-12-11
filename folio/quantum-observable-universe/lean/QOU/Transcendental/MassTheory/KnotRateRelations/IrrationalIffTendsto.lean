import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto

/-!
# `irrational_iff_tendsto`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 irrational_iff_tendsto
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

theorem irrational_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v)) :
    Irrational v ↔ ¬ ∃ r : ℚ, Tendsto s atTop (nhds (r : ℝ)) := by
  rw [← rational_iff_tendsto hs]
  unfold Irrational
  constructor
  · rintro h ⟨r, hr⟩; exact h ⟨r, hr.symm⟩
  · rintro h ⟨r, hr⟩; exact h ⟨r, hr.symm⟩

/-! ## 4₁: unconditional -/

end QOU.Archimedean.KnotRateRelations
