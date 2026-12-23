import QOU.Transcendental.HyperbolicVolume.Cone.MeasurableInvH
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `vol_idealTet_bInv`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `vol_idealTet_bInv`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The inversion preserves the volume of every ideal tetrahedron.** -/
theorem vol_idealTet_bInv (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet (bInv ∘ v)) = H3.vol (idealTet v) := by
  rw [← invH_image_idealTet]
  exact vol_image_of_inverse invH_invH invH_invH measurable_invH measurable_invH
    (fun S hS => vol_image_invH hS) _

end QOU.HyperbolicVolume
