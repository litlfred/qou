import QOU.Transcendental.MassTheory.KnotRateRelations.RationalIffTendsto
import QOU.Transcendental.MassTheory.KnotRateRelations
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol
import QOU.Transcendental.MassTheory.Fig8FailureRestatements
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge
import QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge.VolumeConjectureFiveTwoCLiTwoExt

/-!
# `KnotRateRelations`, step 3 of 7: `irrational_iff_tendsto`

Split from `QOU.Transcendental.MassTheory.KnotRateRelations` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KnotRateRelations.lean`, which holds step 1.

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

end QOU.Archimedean.KnotRateRelations
