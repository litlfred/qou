import QOU.Transcendental.MassTheory.DilogPartBAEFinal.VolumeResWindowLe
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly
import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.TendstoBoundaryMajorant
import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure

/-!
# `DilogPartBAEFinal`, step 3 of 4: `tsum_volume_resWindow_ne_top`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEFinal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tsum_volume_resWindow_ne_top
-/


namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology MeasureTheory
open scoped ENNReal


/-- **Summable window measure** `Σ_m volume(W_m) ≠ ∞`.  From `volume_resWindow_le` +
    `epsBC_summable` (the p-series). -/
theorem tsum_volume_resWindow_ne_top : (∑' m : ℕ, volume (resWindow m)) ≠ ∞ := by
  have hbound : (∑' m : ℕ, volume (resWindow m)) ≤ ∑' m : ℕ, ENNReal.ofReal (2 * epsBC m) :=
    ENNReal.tsum_le_tsum (fun m => volume_resWindow_le m)
  have hfin : (∑' m : ℕ, ENNReal.ofReal (2 * epsBC m)) ≠ ∞ := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun m => by
          have := (epsBC_pos m).le; positivity) (epsBC_summable.mul_left 2)]
    exact ENNReal.ofReal_ne_top
  exact ne_top_of_le_ne_top hfin hbound


end QOU.Archimedean
