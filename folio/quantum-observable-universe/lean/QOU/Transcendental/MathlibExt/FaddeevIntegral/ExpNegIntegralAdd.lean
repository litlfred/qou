/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpSingleIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.FaddeevIntegralShift

/-!
# First shift equation

Archimedean step: T3 `expNegIntegral_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- **First shift equation.** -/
theorem expNegIntegral_add (hg : LineBelow c b) (hg' : LineBelow c b⁻¹) (h0 : 0 < w.re) (h1 : w.re < b⁻¹.re) :
    expNegIntegral c b (w + b) = (1 - exp (w * (2 * Real.pi * I * b))) * expNegIntegral c b w := by
  have h2 := exp_singleIntegral hg' h0 h1
  rw [show expPeriod b⁻¹ = 2 * Real.pi * I * b by unfold expPeriod; rw [div_inv_eq_mul]] at h2
  have h3 : faddeevIntegral c b (w + b) = faddeevIntegral c b w + singleIntegral c b⁻¹ w := by rw [← faddeevIntegral_shift hg hg' h0 h1]; ring
  unfold expNegIntegral
  rw [h3, neg_add, exp_add, exp_neg (singleIntegral c b⁻¹ w)]
  rw [inv_eq_of_mul_eq_one_right h2, mul_comm]

end Complex.Faddeev
