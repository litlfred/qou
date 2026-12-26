import QOU.Transcendental.HyperbolicVolume.Inversion.DetInv3

set_option autoImplicit false

/-!
# The inversion of H³: `coords_invH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `coords_invH`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics in
/-- The inversion as a map of `H³`. -/
noncomputable def invH (p : H3) : H3 :=
  ⟨(‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ • p.z, (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * p.t,
    mul_pos (inv_pos.2 (by nlinarith [p.pos, sq_nonneg ‖p.z‖])) p.pos⟩

open QOU.FluidDynamics in
theorem coords_invH (p : H3) : H3.coords (invH p) = inv3 (H3.coords p) := rfl

end QOU.HyperbolicVolume
