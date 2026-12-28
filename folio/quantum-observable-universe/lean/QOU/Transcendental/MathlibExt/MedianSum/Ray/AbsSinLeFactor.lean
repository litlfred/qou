import QOU.Transcendental.MathlibExt.MedianSum.Ray.HasDerivAtRay

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `abs_sin_le_factor`

A step of `Ray`.

Archimedean step: T2 abs_sin_le_factor
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem abs_sin_le_factor (w ζ : ℂ) : |Real.sin (w.arg - ζ.im)| ≤ ‖1 - w * exp (-ζ)‖ := by
  rcases eq_or_ne w 0 with rfl | hw
  · simpa using Real.abs_sin_le_one _
  have h1 : w * exp (-ζ) = exp ((w.arg - ζ.im : ℝ) * I) * (‖w‖ * Real.exp (-ζ.re) : ℝ) := by
    conv_lhs => rw [← norm_mul_exp_arg_mul_I w, ← re_add_im ζ]
    push_cast
    rw [mul_assoc, ← exp_add, mul_comm (exp _), mul_assoc, ← exp_add]
    congr 2; ring
  have h2 := abs_im_div_norm_le (exp ((w.arg - ζ.im : ℝ) * I)) (‖w‖ * Real.exp (-ζ.re))
  rw [norm_exp_ofReal_mul_I, div_one, exp_ofReal_mul_I_im] at h2
  rwa [h1]

end MathlibExt.MedianSum
