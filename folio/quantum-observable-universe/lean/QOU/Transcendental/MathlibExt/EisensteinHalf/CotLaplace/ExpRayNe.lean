import QOU.Transcendental.MathlibExt.EisensteinHalf.Frullani
import QOU.Transcendental.MathlibExt.MedianSum.Dual

/-!
# The Laplace integral of the cotangent: `exp_ray_ne`

A step of `CotLaplace`.

Archimedean step: T2 exp_ray_ne
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

/-- The odd kernel `1/v - ½ cot(v/2)`. -/
noncomputable def phi (v : ℂ) : ℂ := 1 / v - I * (1 / 2 + 1 / (exp (I * v) - 1))

/-- The Laplace integral of `phi` along the ray through `e`. -/
noncomputable def cotLap (e A : ℂ) : ℂ := ∫ s in Ioi (0 : ℝ), exp (-(A * e * s)) * phi (s * e) * e

end MathlibExt.EisensteinHalf

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include he in
theorem exp_ray_ne {s : ℝ} (hs : 0 < s) :
    ((s : ℂ) * e).im < 0 ∧ exp (I * (s * e)) - 1 ≠ 0 := by
  have h2 : ((s : ℂ) * e).im < 0 := by
    rw [im_ofReal_mul]; exact mul_neg_of_pos_of_neg hs he
  refine ⟨h2, fun h => ?_⟩
  have h1 : ‖exp (I * (s * e))‖ = 1 := by rw [sub_eq_zero.1 h, norm_one]
  rw [norm_exp, Real.exp_eq_one_iff] at h1
  rw [I_mul_re] at h1; linarith

end

end MathlibExt.EisensteinHalf
