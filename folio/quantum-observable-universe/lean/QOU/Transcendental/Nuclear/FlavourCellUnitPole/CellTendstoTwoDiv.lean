import QOU.Transcendental.Nuclear.FlavourCellUnitPole.CellRewrite
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 3 of 8: `cell_tendsto_two_div`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_tendsto_two_div
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- **The `q = 1` value of the cell is `2m / g(1)`.** -/
theorem cell_tendsto_two_div (m : ℝ) (g : ℝ → ℝ) (hg : ContinuousAt g 1) (hg1 : g 1 ≠ 0) :
    Tendsto (fun q : ℝ => 2 * (m / ((q - 1) * g q)) * Real.log q) (𝓝[≠] 1)
      (𝓝 (2 * m / g 1)) := by
  have hgt : Tendsto g (𝓝[≠] 1) (𝓝 (g 1)) := hg.tendsto.mono_left nhdsWithin_le_nhds
  have h := ((tendsto_const_nhds (x := 2 * m)).mul log_div_sub_one_tendsto).mul
    (hgt.inv₀ hg1)
  have e : 2 * m * 1 * (g 1)⁻¹ = 2 * m / g 1 := by ring
  rw [e] at h
  exact h.congr (fun q => (cell_rewrite m q (g q)).symm)
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
