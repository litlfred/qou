import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.NormPhiLe

/-!
# The Laplace integral of the cotangent: `continuousOn_phi_ray`

A step of `CotLaplace`.

Archimedean step: T2 continuousOn_phi_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include he in
theorem continuousOn_phi_ray : ContinuousOn (fun s : ℝ => phi (s * e)) (Ioi 0) := fun s hs => by
  have h1 := (exp_ray_ne he hs).2
  have h2 : (s : ℂ) * e ≠ 0 := fun h => by have := (exp_ray_ne he hs).1; simp [h] at this
  unfold phi
  exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))

end

end MathlibExt.EisensteinHalf
