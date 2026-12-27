import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral.ContDiffCutoff

/-!
# `cutoff_of_le`

Archimedean step: T1 cutoff_of_le
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

theorem cutoff_of_le {s : ℝ} (h : s ≤ 1) : cutoff s = 0 := Real.smoothTransition.zero_of_nonpos (by linarith)

end QOU.HyperbolicVolume.Neumann
