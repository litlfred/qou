import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellTendstoE0
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 5 of 8: `cell_tendsto_closure`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_tendsto_closure
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- The closure unit `m/((q − 1)·g)`, `g = q⁵(q + 1)/(q² + 1)²`, gives `4m` at `q = 1`. -/
theorem cell_tendsto_closure (m : ℝ) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * (q ^ 5 * (q + 1) / (q ^ 2 + 1) ^ 2))) * Real.log q)
      (𝓝[≠] 1) (𝓝 (4 * m)) := by
  have hc : ContinuousAt (fun q : ℝ => q ^ 5 * (q + 1) / (q ^ 2 + 1) ^ 2) 1 := by
    apply ContinuousAt.div (by fun_prop) (by fun_prop)
    positivity
  have h := cell_tendsto_two_div m _ hc (by norm_num)
  have e : 2 * m / ((1 : ℝ) ^ 5 * (1 + 1) / (1 ^ 2 + 1) ^ 2) = 4 * m := by ring
  rwa [e] at h
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
