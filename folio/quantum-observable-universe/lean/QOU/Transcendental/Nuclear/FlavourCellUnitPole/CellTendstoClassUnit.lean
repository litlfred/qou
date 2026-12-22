import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellTendstoClosure
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 6 of 8: `cell_tendsto_classUnit`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_tendsto_classUnit
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- The U-1 class unit `m/f`, `f = (q − 1)·q²(q + 1)/(q⁴ + 1)`, gives `2m` at `q = 1`. -/
theorem cell_tendsto_classUnit (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * (q ^ 2 * (q + 1) / (q ^ 4 + 1)))) * Real.log q)
      (𝓝[≠] 1) (𝓝 (2 * m)) := by
  have hc : ContinuousAt (fun q : ℝ => q ^ 2 * (q + 1) / (q ^ 4 + 1)) 1 := by
    apply ContinuousAt.div (by fun_prop) (by fun_prop)
    positivity
  have h := cell_tendsto_two_div m _ hc (by norm_num)
  have e : 2 * m / ((1 : ℝ) ^ 2 * (1 + 1) / (1 ^ 4 + 1)) = 2 * m := by ring
  rwa [e] at h
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
