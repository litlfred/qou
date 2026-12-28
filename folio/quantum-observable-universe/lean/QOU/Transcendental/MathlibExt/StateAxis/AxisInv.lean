import QOU.Transcendental.MathlibExt.StateAxis.AxisRoot

/-!
# The inverse of b on the imaginary axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_inv
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- For `b² = it`, `0 < t < 1`, `Re b > 0`: `|b| < 1` and `b⁻¹ = (1 − i)/(2 Re b)`. -/
theorem axis_inv {t : ℝ} (ht : 0 < t) (tt : t < 1) {b : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I) :
    ‖b‖ < 1 ∧ b⁻¹.re = 1 / (2 * b.re) ∧ b⁻¹.im = -(1 / (2 * b.re)) ∧ b.im = b.re := by
  obtain ⟨eb, et⟩ := axis_root ht hb
  have im : b.im = b.re := by have := congrArg im eb; simpa using this
  refine ⟨?_, ?_, ?_, im⟩
  · have : ‖b‖ ^ 2 = t := by rw [← norm_pow, hb, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]
    nlinarith [norm_nonneg b]
  · rw [inv_re, normSq_apply, im]; field_simp; ring
  · rw [inv_im, normSq_apply, im]; field_simp; ring

end Complex.StateAxis
