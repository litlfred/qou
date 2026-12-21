import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

/-!
# `KnotRateRelations`, step 2 of 7: `rational_iff_tendsto`

Split from `QOU.Transcendental.MassTheory.KnotRateRelations` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KnotRateRelations.lean`, which holds step 1.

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
