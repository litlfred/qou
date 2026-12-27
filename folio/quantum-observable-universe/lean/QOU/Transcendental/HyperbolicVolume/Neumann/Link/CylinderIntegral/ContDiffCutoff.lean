import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `contDiff_cutoff`

Archimedean step: T1 contDiff_cutoff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

/-- A smooth function that is `0` for `s ≤ 1` and `1` for `s ≥ 2`. -/
noncomputable def cutoff (s : ℝ) : ℝ := Real.smoothTransition (s - 1)

theorem contDiff_cutoff : ContDiff ℝ 2 cutoff := (Real.smoothTransition.contDiff (n := 2)).comp (contDiff_id.sub contDiff_const)

end QOU.HyperbolicVolume.Neumann
