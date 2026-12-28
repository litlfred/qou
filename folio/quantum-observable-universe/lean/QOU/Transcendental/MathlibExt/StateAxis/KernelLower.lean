import QOU.Transcendental.MathlibExt.StateAxis.KernelEq
import QOU.Transcendental.MathlibExt.StateAxis.ExtensionLower

/-!
# The integrand below the real axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 kernel_lower
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **For `b² = it` the integrand is at most a multiple of `e^{lower(z)/t}`** below the real axis and to the right of the
poles. -/
theorem kernel_lower {A D : ℕ} (hAD : A + D = 3) (m : ℝ) {t : ℝ} (ht : 0 < t) (h1 : 2 * Real.pi * t ≤ 1) {b w z : ℂ}
    (hr : 0 < b.re) (hb : b ^ 2 = t * I) (hw : 2 * b * w = 1 + b ^ 2 + z) (hy : z.im ≤ 0)
    (hx : 2 * t ≤ Real.pi * (1 + z.re)) :
    ‖powKernel A D b (m / b) w‖ ≤ 8 * Real.exp 49 * Real.exp (lower D m z / t) := by
  have pi := Real.pi_pos
  have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have u := extension_lower ht h1 hr hb hw hy hx
  have w' : w = (1 + b ^ 2 + z) / (2 * b) := by rw [← hw]; field_simp
  have g : ‖gauss b w‖ = Real.exp ((Real.pi / 4 * ((z ^ 2).re - 1 + t ^ 2) + Real.pi / 6 - Real.pi * t ^ 2 / 6) / t) := by
    have e : Real.pi * I * (w ^ 2 - (b + b⁻¹) * w + (b ^ 2 + b⁻¹ ^ 2 + 3) / 6) =
        ((Real.pi / (4 * t) : ℝ) : ℂ) * (z ^ 2 - (1 + t * I) ^ 2) + ((Real.pi / (6 * t) - Real.pi * t / 6 : ℝ) : ℂ) +
          ((Real.pi / 2 : ℝ) : ℂ) * I := by
      have : w ^ 2 - (b + b⁻¹) * w = (z ^ 2 - (1 + b ^ 2) ^ 2) / (4 * b ^ 2) := by rw [w']; field_simp; ring
      rw [this, inv_pow, hb]; push_cast; field_simp; linear_combination (8 * (t : ℂ) ^ 2) * I_sq
    rw [gauss, norm_exp, e, add_re, add_re, re_ofReal_mul, re_ofReal_mul, ofReal_re, I_re, mul_zero, add_zero, sub_re,
      show ((1 + t * I : ℂ) ^ 2).re = 1 - t ^ 2 by simp [sq]]
    congr 1
    field_simp; ring
  rw [kernel_eq A D m ht hb hw, hAD]
  have hD : (A : ℝ) + D = 3 := by exact_mod_cast hAD
  calc _ ≤ (2 * Real.exp 16 * ‖gauss b w‖ * Real.exp (-(QOU.MathlibExt.cLiTwo (-exp (-(Real.pi * I * z)))).re /
        (2 * Real.pi * t))) ^ 3 * Real.exp ((-(A * Real.pi / 4 * ((z ^ 2).re - 1 + t ^ 2)) + Real.pi * m * (1 + z.re)) / t) := by
        gcongr
    _ = 8 * Real.exp (48 + (D * Real.pi / 4 - Real.pi / 2) * t + lower D m z / t) := by
        rw [g, mul_pow, mul_pow, mul_pow, ← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_nat_mul, mul_assoc, mul_assoc,
          ← Real.exp_add, ← Real.exp_add, mul_assoc, ← Real.exp_add]
        norm_num
        rw [lower, show (A : ℝ) = 3 - D by linarith]; push_cast; field_simp; ring
    _ ≤ 8 * Real.exp (49 + lower D m z / t) := by
        gcongr
        have : (D : ℝ) ≤ 3 := by have : (0 : ℝ) ≤ A := Nat.cast_nonneg A
                                 linarith
        have : D * Real.pi / 4 - Real.pi / 2 ≤ Real.pi / 4 := by nlinarith
        nlinarith
    _ = _ := by rw [Real.exp_add]; ring

end Complex.StateAxis
