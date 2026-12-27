import QOU.Transcendental.MathlibExt.MedianSum.Ray.IntgBound

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `abs_im_div_norm_le`

A step of `Ray`.

Archimedean step: T2 abs_im_div_norm_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem abs_im_div_norm_le (v : ℂ) (r : ℝ) : |v.im| / ‖v‖ ≤ ‖1 - v * r‖ := by
  rcases eq_or_ne v 0 with rfl | hv
  · simp
  have h0 : 0 < ‖v‖ := norm_pos_iff.2 hv
  rw [div_le_iff₀ h0, ← abs_of_nonneg (mul_nonneg (norm_nonneg (1 - v * r)) h0.le)]
  refine sq_le_sq.1 ?_
  rw [mul_pow, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
  simp only [sub_re, one_re, mul_re, ofReal_re, ofReal_im, mul_zero, sub_zero, sub_im, one_im,
    mul_im, zero_sub, zero_add]
  nlinarith [sq_nonneg (v.re - r * (v.re ^ 2 + v.im ^ 2))]

end MathlibExt.MedianSum
