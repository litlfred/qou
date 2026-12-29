import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral.ContinuousDerivCutoff

/-!
# `deriv_cutoff_eq_zero`

Archimedean step: T1 deriv_cutoff_eq_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

theorem deriv_cutoff_eq_zero {s : ℝ} (h : s < 1 ∨ 2 < s) : deriv cutoff s = 0 := by
  rcases h with h | h
  · have : cutoff =ᶠ[𝓝 s] fun _ => 0 := by filter_upwards [Iio_mem_nhds h] with t ht using cutoff_of_le (le_of_lt ht)
    rw [this.deriv_eq, deriv_const]
  · have : cutoff =ᶠ[𝓝 s] fun _ => 1 := by filter_upwards [Ioi_mem_nhds h] with t ht using cutoff_of_ge (le_of_lt ht)
    rw [this.deriv_eq, deriv_const]

end QOU.HyperbolicVolume.Neumann
