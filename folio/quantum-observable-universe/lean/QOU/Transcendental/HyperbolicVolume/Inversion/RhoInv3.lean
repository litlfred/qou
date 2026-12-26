import QOU.Transcendental.HyperbolicVolume.Inversion.CoordsInvH

set_option autoImplicit false

/-!
# The inversion of H³: `rho_inv3`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `rho_inv3`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem rho_inv3 (p : ℂ × ℝ) (hp : 0 < p.2) :
    ‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2 = (‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹ := by
  have hr : 0 < ‖p.1‖ ^ 2 + p.2 ^ 2 := by nlinarith [sq_nonneg ‖p.1‖]
  simp only [inv3, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hr), mul_pow]
  field_simp

end QOU.HyperbolicVolume
