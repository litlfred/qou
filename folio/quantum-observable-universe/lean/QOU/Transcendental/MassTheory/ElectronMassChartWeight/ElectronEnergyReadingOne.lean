import QOU.Transcendental.MassTheory.ElectronMassChartWeight.ElectronEnergyReading
import QOU.Observations.ElectronMassChartWeight
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `ElectronMassChartWeight`, step 3 of 5: `electron_energy_reading_one`

Split from `QOU.Transcendental.MassTheory.ElectronMassChartWeight` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 electron_energy_reading_one
-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight
open QOU.Observations.ElectronWeightAdditivity QOU.Observations.ElectronMassChartWeight

/-- **At `q = 1` the electron's mass-chart weight is the writhe, `3`.** -/
theorem electron_energy_reading_one : (1 : ℝ) * deriv tauE 1 / tauE 1 = 3 := by
  rw [electron_energy_reading 1 one_pos, wE_one]
end QOU.Transcendental.MassTheory.ElectronMassChartWeight
