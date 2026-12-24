/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAdd

/-!
# `e^{2πi w b}` has period `1/b`

Archimedean step: T3 `expMul_add_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- `e^{2πi w b}` has period `1/b`. -/
theorem expMul_add_inv (hb : b ≠ 0) (w : ℂ) : expMul b (w + b⁻¹) = expMul b w := by
  rw [expMul_add, inv_mul_cancel₀ hb, mul_one, exp_two_pi_mul_I, mul_one]

end Complex.Faddeev
