/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The regularised denominator is entire

Archimedean step: T3 `differentiable_regDenominator`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- The regularised denominator is entire. -/
theorem differentiable_regDenominator (a : ℂ) : Differentiable ℂ fun s : ℂ => dslope exp 0 (a * I * (s - (expPeriod a).im)) := by
  have h : Differentiable ℂ (dslope exp 0) := fun _ => ((differentiableOn_dslope (s := univ) univ_mem).2
    differentiable_exp.differentiableOn).differentiableAt univ_mem
  exact h.comp (by fun_prop)

end Complex.Faddeev
