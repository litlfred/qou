import QOU.Transcendental.HyperbolicVolume.Cone.BInvBInv

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `invH_invH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `invH_invH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem invH_invH (p : H3) : invH (invH p) = p := by
  apply H3.isOpenEmbedding_coords.injective
  rw [coords_invH, coords_invH, inv3_inv3 _ p.pos]

end QOU.HyperbolicVolume
