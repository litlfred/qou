import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral.DerivCutoffNonneg

/-!
# `continuous_deriv_cutoff`

Archimedean step: T1 continuous_deriv_cutoff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function

theorem continuous_deriv_cutoff : Continuous (deriv cutoff) := contDiff_cutoff.1.continuous_deriv (by norm_num)

end QOU.HyperbolicVolume.Neumann
