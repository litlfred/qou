import QOU.Transcendental.Observations.E0ScaleChart.NegLogTauEContinuousAt

/-!
# `E0ScaleChart`, step 5 of 9: `negLogTauE_one_ne`

Split from `QOU.Transcendental.Observations.E0ScaleChart` so that each module carries one archimedean step.
The file's overview is in `E0ScaleChart.lean`. Statement and proof unchanged.

Archimedean step: T3 negLogTauE_one_ne
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.E0ScaleChart
open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

theorem negLogTauE_one_ne : -Real.log (tauE (1 : ℝ)) ≠ 0 := by
  rw [tauE_one, invOf_eq_inv, Real.log_inv, neg_neg]
  exact (Real.log_pos (by norm_num)).ne'

end QOU.Transcendental.Observations.E0ScaleChart
