import QOU.Transcendental.HyperbolicVolume.Triangle.MeasurableHeightDensity

set_option autoImplicit false

/-!
# The volume over a triangle: `exp_add_two_pi`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `exp_add_two_pi`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem exp_add_two_pi (x : ℝ) : exp (((x + 2 * π : ℝ) : ℂ) * I) = exp ((x : ℂ) * I) := by
  have : (((x + 2 * π : ℝ)) : ℂ) * I = (x : ℂ) * I + 2 * π * I := by push_cast; ring
  rw [this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]

end QOU.HyperbolicVolume
