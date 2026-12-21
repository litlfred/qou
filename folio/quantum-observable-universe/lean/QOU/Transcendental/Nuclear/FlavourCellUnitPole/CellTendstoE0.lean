import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellTendstoTwoDiv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 4 of 8: `cell_tendsto_E0`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_tendsto_E0
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- The U-1 unit `E₀ = m/(q(q − 1))` gives the cell value `2m` at `q = 1`. -/
theorem cell_tendsto_E0 (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / (q * (q - 1))) * Real.log q) (𝓝[≠] 1) (𝓝 (2 * m)) := by
  have h := cell_tendsto_two_div m (fun q => q) continuousAt_id one_ne_zero
  simp only [div_one] at h
  exact h.congr (fun q => by rw [mul_comm q (q - 1)])
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
