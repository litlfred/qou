/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableRegDenominator

/-!
# The regularised integrand is holomorphic on its domain

Archimedean step: T3 `differentiableOn_regIntegrand`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a w : ℂ}

/-- The regularised integrand is holomorphic on its domain. -/
theorem differentiableOn_regIntegrand (ha : a ≠ 0) (w : ℂ) : DifferentiableOn ℂ (regIntegrand a w) (regDomain a) := fun s hs => by
  refine (DifferentiableAt.div ?_ ((differentiable_regDenominator a s).const_mul _)
    (mul_ne_zero (mul_ne_zero ha I_ne_zero) hs)).differentiableWithinAt
  unfold rotated; fun_prop

end Complex.Faddeev
