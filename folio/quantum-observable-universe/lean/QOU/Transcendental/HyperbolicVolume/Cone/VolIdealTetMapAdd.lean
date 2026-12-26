import QOU.Transcendental.HyperbolicVolume.Cone.TransHImageIdealTet
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `vol_idealTet_map_add`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `vol_idealTet_map_add`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Translations preserve the volume of every ideal tetrahedron.** -/
theorem vol_idealTet_map_add (b : ℂ) (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet (fun i => (v i).map (· + b))) = H3.vol (idealTet v) := by
  rw [← transH_image_idealTet]
  exact vol_image_transH b _

end QOU.HyperbolicVolume
