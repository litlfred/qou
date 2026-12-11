import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.KnotRateRelations.LinearRelationIffTendsto

/-!
# `rational_iff_tendsto`

One link of `QOU.Transcendental.MassTheory.KnotRateRelations`:
Exact growth rates of the 4₁ and 5₂ towers, and what a relation with `π` would make them.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 rational_iff_tendsto
-/

namespace QOU.Archimedean.KnotRateRelations
open Real Filter

/-- **Rationality of the limit, exactly.** `v ∈ ℚ` iff the rate tends to a rational. -/
theorem rational_iff_tendsto {s : ℕ → ℝ} {v : ℝ} (hs : Tendsto s atTop (nhds v)) :
    (∃ r : ℚ, v = r) ↔ ∃ r : ℚ, Tendsto s atTop (nhds (r : ℝ)) := by
  constructor
  · rintro ⟨r, rfl⟩; exact ⟨r, hs⟩
  · rintro ⟨r, hr⟩; exact ⟨r, tendsto_nhds_unique hs hr⟩

end QOU.Archimedean.KnotRateRelations
