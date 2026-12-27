import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral.CutoffOfLe

/-!
# `cutoff_of_ge`

Archimedean step: T1 cutoff_of_ge
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

theorem cutoff_of_ge {s : ℝ} (h : 2 ≤ s) : cutoff s = 1 := Real.smoothTransition.one_of_one_le (by linarith)

end QOU.HyperbolicVolume.Neumann
