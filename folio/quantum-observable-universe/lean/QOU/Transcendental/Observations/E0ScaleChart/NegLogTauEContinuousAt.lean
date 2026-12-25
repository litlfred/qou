import QOU.Transcendental.Observations.E0ScaleChart.TraceChartNeE0Tower

/-!
# `E0ScaleChart`, step 4 of 9: `negLogTauE_continuousAt`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 negLogTauE_continuousAt
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

theorem negLogTauE_continuousAt : ContinuousAt (fun q : ℝ => -Real.log (tauE q)) 1 :=
  ((Real.continuousAt_log (tauE_one_ne (R := ℝ) two_ne_zero.isUnit)).comp tauE_continuousAt).neg

end QOU.Transcendental.Observations.E0ScaleChart
