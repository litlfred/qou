import QOU.Transcendental.MassTheory.EnergyScaleBridge.ElectronLogNeg

/-!
# `EnergyScaleBridge`, step 5 of 6: `beta_pos`

Split from `QOU.Transcendental.MassTheory.EnergyScaleBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyScaleBridge.lean`.

Archimedean step: T3 beta_pos
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- `β = log q > 0` for `q > 1`. -/
theorem beta_pos (q : ℝ) (h : 1 < q) : 0 < Real.log q := Real.log_pos h

end QOU.Transcendental.MassTheory.EnergyScaleBridge
