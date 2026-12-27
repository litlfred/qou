import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.ContinuousOnPhiRay

/-!
# The Laplace integral of the cotangent: `norm_exp_mul_le`

A step of `CotLaplace`.

Archimedean step: T2 norm_exp_mul_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

theorem norm_exp_mul_le {A : ℂ} {C s : ℝ} {x : ℂ} (hn : ‖e‖ = 1) (hx : ‖x‖ ≤ C * s) :
    ‖exp (-(A * e * s)) * x * e‖ ≤ C * (Real.exp (-((A * e).re * s)) * s ^ 1) := by
  rw [norm_mul, norm_mul, hn, mul_one, norm_exp_ray]
  calc _ ≤ Real.exp (-((A * e).re * s)) * (C * s) := by gcongr
    _ = _ := by ring

end

end MathlibExt.EisensteinHalf
