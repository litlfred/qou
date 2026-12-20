import QOU.Transcendental.Observations.E0ScaleChart.LogUnitNeAux

/-!
# `E0ScaleChart`, step 8 of 9: `logUnit_ne_e0`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 logUnit_ne_e0
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

/-- **The derived per-nat unit is not the order-zero E₀**, on any right neighbourhood of 1. -/
theorem logUnit_ne_e0 {me : ℝ} (hme : me ≠ 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / e0Weight q :=
  logUnit_ne_aux hme e0Weight (fun _ hq => e0Weight_ne hq) e0Weight_continuousAt e0Weight_one

end QOU.Transcendental.Observations.E0ScaleChart
