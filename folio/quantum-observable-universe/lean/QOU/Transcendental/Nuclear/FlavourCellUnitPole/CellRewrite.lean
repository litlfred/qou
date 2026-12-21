import QOU.Transcendental.Nuclear.FlavourCellUnitPole.LogDivSubOneTendsto
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 2 of 8: `cell_rewrite`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cell_rewrite
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole
open Filter Topology

/-- Algebraic rewriting of the cell, valid for every `q` (division by zero is zero). -/
theorem cell_rewrite (m q gq : ℝ) :
    2 * (m / ((q - 1) * gq)) * Real.log q = 2 * m * (Real.log q / (q - 1)) * gq⁻¹ := by
  simp only [div_eq_mul_inv, mul_inv]
  ring
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
