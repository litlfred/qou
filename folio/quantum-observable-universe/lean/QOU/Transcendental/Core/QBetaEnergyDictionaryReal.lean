import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# QOU.Thermo — Archimedean `Real.exp` / `Real.log` Instantiation of `β = ln q`

Real-analytic instantiation of `QOU.Core.QBetaEnergyDictionary` (`prop:beta-eq-ln-q-dictionary`).

Archimedean step: T3 `logPos_of_one_lt`. The remaining 4 statement(s) of this file are one per module in the `QBetaEnergyDictionaryReal/` chain; import `QOU.Transcendental.Core.QBetaEnergyDictionaryReal.PartitionSumEqReal` for all of them.

-/

set_option autoImplicit false

namespace QOU.Thermo

open scoped BigOperators

/-- Boltzmann weight `e^{-β E}` at inverse temperature `β`. -/
noncomputable def boltzmann (β E : ℝ) : ℝ := Real.exp (-β * E)

/-- Energy read off from a positive weight: `E = -ln y / β`. -/
noncomputable def energyOf (β y : ℝ) : ℝ := -Real.log y / β

/-- For the substrate regime `q > 1`, the inverse temperature `β = ln q` is positive. -/
theorem logPos_of_one_lt {q : ℝ} (hq : 1 < q) : 0 < Real.log q :=
  Real.log_pos hq


end QOU.Thermo
