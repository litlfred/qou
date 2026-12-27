import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral.CutoffOfGe

/-!
# `deriv_cutoff_nonneg`

Archimedean step: T1 deriv_cutoff_nonneg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

theorem deriv_cutoff_nonneg (s : ℝ) : 0 ≤ deriv cutoff s :=
  (Real.smoothTransition.monotone.comp fun _ _ h => sub_le_sub_right h 1).deriv_nonneg

end QOU.HyperbolicVolume.Neumann
