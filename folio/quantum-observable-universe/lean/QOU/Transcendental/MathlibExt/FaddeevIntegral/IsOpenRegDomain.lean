/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.DifferentiableRegDenominator

/-!
# The domain of the regularised integrand is open

Archimedean step: T3 `isOpen_regDomain`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- The domain of the regularised integrand is open. -/
theorem isOpen_regDomain (a : ℂ) : IsOpen (regDomain a) := isOpen_ne.preimage (differentiable_regDenominator a).continuous

end Complex.Faddeev
