/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralInv
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAdd

/-!
# Second shift equation

Archimedean step: T3 `expNegIntegral_add_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- **Second shift equation.** -/
theorem expNegIntegral_add_inv (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (h0 : 0 < w.re) (h1 : w.re < b.re) :
    expNegIntegral c b (w + b⁻¹) = (1 - exp (w * (2 * Real.pi * I * b⁻¹))) * expNegIntegral c b w := by
  have := expNegIntegral_add (b := b⁻¹) hg' (by rwa [inv_inv]) h0 (by rwa [inv_inv])
  rwa [expNegIntegral_inv, expNegIntegral_inv] at this

end Complex.Faddeev
