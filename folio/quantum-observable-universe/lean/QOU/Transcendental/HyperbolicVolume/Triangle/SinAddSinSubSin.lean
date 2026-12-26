import QOU.Transcendental.HyperbolicVolume.Triangle.EdgeContribution

set_option autoImplicit false

/-!
# The volume over a triangle: `sin_add_sin_sub_sin`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `sin_add_sin_sub_sin`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- `sin x + sin y − sin(x + y) = 4 sin(x/2) sin(y/2) sin((x+y)/2)`. -/
theorem sin_add_sin_sub_sin (p q : ℝ) :
    Real.sin (2 * p) + Real.sin (2 * q) - Real.sin (2 * p + 2 * q)
      = 4 * Real.sin p * Real.sin q * Real.sin (p + q) := by
  rw [show 2 * p + 2 * q = 2 * (p + q) by ring, Real.sin_two_mul, Real.sin_two_mul,
    Real.sin_two_mul, Real.sin_add, Real.cos_add]
  linear_combination (-2 * Real.cos q * Real.sin q) * Real.sin_sq_add_cos_sq p
    + (-2 * Real.cos p * Real.sin p) * Real.sin_sq_add_cos_sq q

end QOU.HyperbolicVolume
