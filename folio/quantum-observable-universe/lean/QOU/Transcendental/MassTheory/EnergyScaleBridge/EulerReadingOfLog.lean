import QOU.Observations.EnergyScaleBridge
import QOU.Observations.ElectronWeightAdditivity
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# `EnergyScaleBridge`, step 1 of 6: `euler_reading_of_log`

Split from `QOU.Transcendental.MassTheory.EnergyScaleBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyScaleBridge.lean`.

Archimedean step: T3 euler_reading_of_log
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- **The mass-chart reading is the Euler derivative of the log-chart reading.** -/
theorem euler_reading_of_log (f : ℝ → ℝ) (f' q : ℝ) (hf : HasDerivAt f f' q) (hpos : 0 < f q) :
    HasDerivAt (fun x => Real.log (f x)) (f' / f q) q ∧ q * (f' / f q) = q * f' / f q := by
  refine ⟨hf.log hpos.ne', by ring⟩

end QOU.Transcendental.MassTheory.EnergyScaleBridge
