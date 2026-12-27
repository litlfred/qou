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

/-- The function is smooth and tends to `1`. -/
theorem contDiff_cutoff : ContDiff ℝ 2 cutoff ∧ Tendsto cutoff atTop (𝓝 1) :=
  ⟨(Real.smoothTransition.contDiff (n := 2)).comp (contDiff_id.sub contDiff_const), tendsto_const_nhds.congr' (by
    filter_upwards [eventually_ge_atTop 2] with r hr using (Real.smoothTransition.one_of_one_le (by linarith)).symm)⟩

end QOU.HyperbolicVolume.Neumann
