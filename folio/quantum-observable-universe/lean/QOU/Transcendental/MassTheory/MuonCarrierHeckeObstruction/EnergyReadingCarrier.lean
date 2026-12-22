import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction.TauElectronLogDerivAtOne
import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction

/-!
# `MuonCarrierHeckeObstruction`, step 5 of 6: `energy_reading_carrier`

Split from `QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energy_reading_carrier
-/

namespace QOU.Transcendental.MuonCarrierHeckeObstruction

open Filter Topology Polynomial

/-- **The energy reading's carrier is `V/w_e(1)`.** If the electron's weight tends to `we ≠ 0`
and `ℏ² w_μ → V`, then `ℏ² w_μ/w_e → V/we`. With the energy reading `we = 3` (writhe). -/
theorem energy_reading_carrier {α : Type*} {l : Filter α} (h wmu we : α → ℝ) (V e : ℝ)
    (he : e ≠ 0) (hwe : Tendsto we l (𝓝 e))
    (hmu : Tendsto (fun x => h x ^ 2 * wmu x) l (𝓝 V)) :
    Tendsto (fun x => h x ^ 2 * wmu x / we x) l (𝓝 (V / e)) :=
  hmu.div hwe he

end QOU.Transcendental.MuonCarrierHeckeObstruction
