/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `integral_eq_integral_Ioi_add_neg`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- folding a real-line integral onto the half line -/
theorem integral_eq_integral_Ioi_add_neg {R : ℝ → ℂ} (h : Integrable R) : ∫ t, R t = ∫ t in Ioi 0, (R t + R (-t)) := by
  have hn : Integrable fun t => R (-t) := h.comp_neg
  rw [integral_add h.integrableOn hn.integrableOn, integral_comp_neg_Ioi, neg_zero, add_comm]
  exact (intervalIntegral.integral_Iic_add_Ioi h.integrableOn h.integrableOn).symm

end Complex.Faddeev
