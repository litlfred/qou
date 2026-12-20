import QOU.Transcendental.Observations.E0ScaleChart.NegLogTauEOneNe

/-!
# `E0ScaleChart`, step 6 of 9: `negLogTauE_pos`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 negLogTauE_pos
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

/-- `ln τ_e < 0` on `(1, 6/5)`, so the log unit is defined there. -/
theorem negLogTauE_pos {q : ℝ} (h1 : 1 < q) (h2 : q < 6 / 5) : 0 < -Real.log (tauE q) := by
  have hτ := tauE_pos q (by linarith)
  have hτ1 := tauE_lt_one q h1.le h2.le
  linarith [Real.log_neg hτ hτ1]

end QOU.Transcendental.Observations.E0ScaleChart
