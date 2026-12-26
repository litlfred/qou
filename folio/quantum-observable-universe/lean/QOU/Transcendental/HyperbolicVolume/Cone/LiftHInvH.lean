import QOU.Transcendental.HyperbolicVolume.Cone.RhoPos

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `liftH_invH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `liftH_invH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem liftH_invH (p : H3) :
    liftH (invH p) = (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ • swapL (liftH p) := by
  have h := rho_inv3 (H3.coords p) p.pos
  simp only [H3.coords] at h
  simp only [liftH, swapL, LinearMap.coe_mk, AddHom.coe_mk, Prod.smul_mk, smul_eq_mul]
  refine Prod.ext ?_ (Prod.ext rfl ?_)
  · show ‖(inv3 (p.z, p.t)).1‖ ^ 2 + (inv3 (p.z, p.t)).2 ^ 2 = _
    rw [h, mul_one]
  · show (1 : ℝ) = (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * (‖p.z‖ ^ 2 + p.t ^ 2)
    rw [inv_mul_cancel₀ (rho_pos p).ne']

end QOU.HyperbolicVolume
