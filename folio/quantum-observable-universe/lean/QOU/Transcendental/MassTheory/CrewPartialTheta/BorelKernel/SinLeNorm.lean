import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.AnalyticAtBorelFn

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `sin_le_norm`

A step of `BorelKernel`.

Archimedean step: T2 sin_le_norm
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem sin_le_norm {ε : ℝ} (r : ℝ) : |Real.sin ε| ≤ ‖1 - (r : ℂ) * exp (ε * I)‖ := by
  have h3 := abs_im_div_norm_le (exp (ε * I)) r
  rwa [norm_exp_ofReal_mul_I, div_one, exp_ofReal_mul_I_im, mul_comm] at h3

end MathlibExt.PartialTheta
