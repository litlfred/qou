import QOU.Transcendental.HyperbolicVolume.Inversion.RhoInv3

set_option autoImplicit false

/-!
# The inversion of H³: `inv3_inv3`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `inv3_inv3`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem inv3_inv3 (p : ℂ × ℝ) (hp : 0 < p.2) : inv3 (inv3 p) = p := by
  have hr : 0 < ‖p.1‖ ^ 2 + p.2 ^ 2 := by nlinarith [sq_nonneg ‖p.1‖]
  have h := rho_inv3 p hp
  ext
  · show (‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2)⁻¹ • (inv3 p).1 = p.1
    rw [h, inv_inv, inv3, smul_smul, mul_inv_cancel₀ hr.ne', one_smul]
  · show (‖(inv3 p).1‖ ^ 2 + (inv3 p).2 ^ 2)⁻¹ * (inv3 p).2 = p.2
    rw [h, inv_inv, inv3, ← mul_assoc, mul_inv_cancel₀ hr.ne', one_mul]

end QOU.HyperbolicVolume
