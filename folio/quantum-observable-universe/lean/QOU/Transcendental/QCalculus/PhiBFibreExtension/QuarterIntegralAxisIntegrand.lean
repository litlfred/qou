/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.PhiBFibreExtension.IntegralAxisIntegrand

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `quarter_integral_axisIntegrand`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- the phase of the paper is the logarithm of Faddeev's integral on the axis -/
theorem quarter_integral_axisIntegrand {b c : ℝ} (hb : 0 < b) (hc : 0 < c) (h1 : c * b < Real.pi) (h2 : c * b⁻¹ < Real.pi) (x : ℝ) :
    1 / 4 * ∫ t : ℝ, axisIntegrand b x (t + c * I) = (phase b x : ℂ) * I := by
  rw [integral_axisIntegrand hb hc h1 h2]; unfold phase axisResidue; push_cast; ring

end Complex.Faddeev
