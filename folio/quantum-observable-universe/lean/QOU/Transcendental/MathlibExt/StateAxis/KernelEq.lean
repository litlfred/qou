import QOU.Transcendental.MathlibExt.StateAxis.Defs

/-!
# The integrand in the variable z

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 kernel_eq
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- For `b² = it` and `z = 2bw − 1 − b²` the elementary factors of the integrand are `e^{(⋯)/t}` with a quadratic polynomial
in `z`. -/
theorem kernel_eq (A D : ℕ) (m : ℝ) {t : ℝ} (ht : 0 < t) {b w z : ℂ} (hb : b ^ 2 = t * I) (hw : 2 * b * w = 1 + b ^ 2 + z) :
    ‖powKernel A D b (m / b) w‖ = ‖extension b w‖ ^ (A + D) *
      Real.exp ((-(A * Real.pi / 4 * ((z ^ 2).re - 1 + t ^ 2)) + Real.pi * m * (1 + z.re)) / t) := by
  have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have b0 : b ≠ 0 := by rintro rfl; simp at hb; exact ht.ne' hb
  have w' : w = (1 + b ^ 2 + z) / (2 * b) := by rw [← hw]; field_simp
  have e1 : -(A * (Real.pi * I * (w ^ 2 - (b + b⁻¹) * w))) =
      ((-(A * Real.pi / (4 * t)) : ℝ) : ℂ) * (z ^ 2 - (1 + t * I) ^ 2) := by
    have : w ^ 2 - (b + b⁻¹) * w = (z ^ 2 - (1 + b ^ 2) ^ 2) / (4 * b ^ 2) := by rw [w']; field_simp; ring
    rw [this, hb]; push_cast; field_simp
  have e2 : 2 * Real.pi * I * (m / b) * w = ((Real.pi * m / t : ℝ) : ℂ) * (1 + t * I + z) := by
    have : 2 * Real.pi * I * (m / b) * w = Real.pi * I * m * (2 * b * w) / b ^ 2 := by field_simp
    rw [this, hw, hb]; push_cast; field_simp
  rw [powKernel, e1, e2, norm_mul, norm_mul, norm_pow, norm_exp, norm_exp, mul_assoc, ← Real.exp_add, re_ofReal_mul, re_ofReal_mul]
  congr 2
  rw [sub_re, add_re, add_re, show ((1 + t * I : ℂ) ^ 2).re = 1 - t ^ 2 by simp [sq]]
  simp
  field_simp; ring

end Complex.StateAxis
