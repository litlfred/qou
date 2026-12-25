import QOU.Transcendental.HyperbolicVolume.Geometry.NormRExp

set_option autoImplicit false

/-!
# Plane geometry of fans: `cross_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Geometry`.

Archimedean step: T3 `cross_exp`
-/

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

theorem cross_exp {R : ℝ} (x y : ℝ) :
    cross ((R : ℂ) * exp ((x : ℝ) * I)) ((R : ℂ) * exp ((y : ℝ) * I)) = R ^ 2 * Real.sin (y - x) := by
  rw [cross_eq]
  simp only [mul_re, mul_im, ofReal_re, ofReal_im, zero_mul, sub_zero, add_zero,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Real.sin_sub]
  ring

end QOU.HyperbolicVolume
