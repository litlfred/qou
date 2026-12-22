import QOU.Transcendental.Observations.E0ScaleChart

/-!
# `E0ScaleChart`, step 1 of 9: `framedTrace_continuousAt`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 framedTrace_continuousAt
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity
section Trace
variable {β : Type*} [Fintype β] [DecidableEq β]

theorem framedTrace_continuousAt (fe : ℝ → ℝ) (hfe : ContinuousAt fe 1)
    (we : List (Letter β)) : ContinuousAt (fun q => fe q * traceD q we) 1 :=
  hfe.mul (traceD_continuousAt_one we)

end Trace
end QOU.Transcendental.Observations.E0ScaleChart
