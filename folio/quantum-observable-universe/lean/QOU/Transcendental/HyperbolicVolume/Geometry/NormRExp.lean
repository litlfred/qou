import QOU.Transcendental.HyperbolicVolume.Geometry.ClosedFanEqImage

set_option autoImplicit false

/-!
# Plane geometry of fans: `norm_R_exp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Geometry`.

Archimedean step: T3 `norm_R_exp`
-/

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

theorem norm_R_exp {R : ℝ} (hR : 0 < R) (x : ℝ) : ‖(R : ℂ) * exp ((x : ℝ) * I)‖ = R := by
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR,
    mul_one]

end QOU.HyperbolicVolume
