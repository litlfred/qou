import QOU.Transcendental.MassTheory.EnergyScaleBridge.ChartGapReal

/-!
# `EnergyScaleBridge`, step 4 of 6: `electron_log_neg`

Split from `QOU.Transcendental.MassTheory.EnergyScaleBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyScaleBridge.lean`.

Archimedean step: T3 electron_log_neg
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- `L_e = log τ_e < 0` on `1 ≤ q ≤ 6/5`. -/
theorem electron_log_neg (q : ℝ) (h1 : 1 ≤ q) (h2 : q ≤ 6 / 5) : Real.log (tauE q) < 0 :=
  Real.log_neg (tauE_pos q (by linarith)) (tauE_lt_one q h1 h2)

end QOU.Transcendental.MassTheory.EnergyScaleBridge
