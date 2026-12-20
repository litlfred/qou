import QOU.Transcendental.Observations.E0ScaleChart.LogUnitNeE0

/-!
# `E0ScaleChart`, step 9 of 9: `logUnit_ne_e0Tower`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 logUnit_ne_e0Tower
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

/-- **The derived per-nat unit is not the tower-summed E₀** either. -/
theorem logUnit_ne_e0Tower {me : ℝ} (hme : me ≠ 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / e0TowerWeight q :=
  logUnit_ne_aux hme e0TowerWeight (fun _ hq => e0TowerWeight_ne hq (lt_trans zero_lt_one hq).ne'.isUnit)
    e0TowerWeight_continuousAt e0TowerWeight_one

end QOU.Transcendental.Observations.E0ScaleChart
