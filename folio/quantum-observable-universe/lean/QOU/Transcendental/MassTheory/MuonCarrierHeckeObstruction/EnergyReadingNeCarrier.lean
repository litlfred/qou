import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction.EnergyReadingCarrier
import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction

/-!
# `MuonCarrierHeckeObstruction`, step 6 of 6: `energy_reading_ne_carrier`

Split from `QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energy_reading_ne_carrier
-/

namespace QOU.Transcendental.MuonCarrierHeckeObstruction

open Filter Topology Polynomial

/-- **The energy reading misses the carrier by the writhe.** With `w_e → 3` and `V ≠ 0`, the
carrier `ℏ² w_μ/w_e` tends to `V/3 ≠ V`. -/
theorem energy_reading_ne_carrier {α : Type*} {l : Filter α} [l.NeBot] (h wmu we : α → ℝ)
    (V : ℝ) (hV : V ≠ 0) (hwe : Tendsto we l (𝓝 3))
    (hmu : Tendsto (fun x => h x ^ 2 * wmu x) l (𝓝 V)) :
    ¬ Tendsto (fun x => h x ^ 2 * wmu x / we x) l (𝓝 V) := by
  intro hc
  have h1 := energy_reading_carrier h wmu we V 3 (by norm_num) hwe hmu
  have := tendsto_nhds_unique h1 hc
  apply hV
  linarith

end QOU.Transcendental.MuonCarrierHeckeObstruction
