import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic
import QOU.Core.FlavourCellUnitPole

/-!
# `FlavourCellUnitPole`, step 1 of 8: `log_div_sub_one_tendsto`

Split from `QOU.Transcendental.Nuclear.FlavourCellUnitPole` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_div_sub_one_tendsto
-/

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole

open Filter Topology

/-- `log q / (q − 1) → 1` as `q → 1`, `q ≠ 1`: the slope of `log` at 1. -/
theorem log_div_sub_one_tendsto :
    Tendsto (fun q : ℝ => Real.log q / (q - 1)) (𝓝[≠] 1) (𝓝 1) := by
  have h := hasDerivAt_iff_tendsto_slope.mp (Real.hasDerivAt_log (one_ne_zero (α := ℝ)))
  simp only [inv_one] at h
  refine h.congr' (Eventually.of_forall fun q => ?_)
  simp [slope_def_field, Real.log_one]
end QOU.Transcendental.Nuclear.FlavourCellUnitPole
