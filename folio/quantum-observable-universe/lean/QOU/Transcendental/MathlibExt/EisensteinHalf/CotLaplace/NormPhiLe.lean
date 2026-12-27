import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.CotRayDen

/-!
# The Laplace integral of the cotangent: `norm_phi_le`

A step of `CotLaplace`.

Archimedean step: T2 norm_phi_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
theorem norm_phi_le {s : ℝ} (hs : 0 < s) :
    ‖phi (s * e)‖ ≤ 2 / (2 * Real.pi * |e.im|) ^ 2 * (∑' j : ℕ, 1 / ((j : ℝ) + 1) ^ 2) * s := by
  rw [phi, ← (hasSum_cot (exp_ray_ne he hs).1).tsum_eq]
  refine tsum_of_norm_bounded ((summable_sq.hasSum.mul_left _).mul_right s) fun j => ?_
  exact norm_cotRay_le hn he j hs

end

end MathlibExt.EisensteinHalf
