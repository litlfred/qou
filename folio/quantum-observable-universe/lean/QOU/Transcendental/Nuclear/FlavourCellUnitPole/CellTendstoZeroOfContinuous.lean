import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellTendstoClassUnit
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 7 of 8: `cell_tendsto_zero_of_continuous`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_tendsto_zero_of_continuous
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- A unit without a pole (continuous at 1) gives the cell value `0` at `q = 1`. -/
theorem cell_tendsto_zero_of_continuous (U : ℝ → ℝ) (hU : ContinuousAt U 1) :
    Tendsto (fun q : ℝ => 2 * U q * Real.log q) (𝓝 1) (𝓝 0) := by
  have hl : ContinuousAt Real.log 1 := Real.continuousAt_log one_ne_zero
  have h := ((tendsto_const_nhds (x := (2 : ℝ))).mul hU.tendsto).mul hl.tendsto
  simpa [Real.log_one] using h

end QOU.Transcendental.Nuclear.FlavourCellUnitPole
