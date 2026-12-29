import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.SinLeNorm

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `ray_slit`

A step of `BorelKernel`.

Archimedean step: T2 ray_slit
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem ray_slit {ε : ℝ} (hε : Real.sin ε ≠ 0) {r : ℝ} (hr : 0 ≤ r) :
    1 - (r : ℂ) * exp (ε * I) ∈ slitPlane := by
  rcases hr.eq_or_lt with rfl | hr
  · simp
  · right
    rw [sub_im, one_im, im_ofReal_mul, exp_ofReal_mul_I_im, zero_sub, neg_ne_zero]
    exact mul_ne_zero hr.ne' hε

end MathlibExt.PartialTheta
