import QOU.Transcendental.HyperbolicVolume.Cone.TransHMemIdealTet

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `transH_image_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `transH_image_idealTet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem transH_image_idealTet (b : ℂ) (v : Fin 4 → Option ℂ) :
    transH b '' idealTet v = idealTet (fun i => (v i).map (· + b)) := by
  ext q; constructor
  · rintro ⟨p, hp, rfl⟩; exact transH_mem_idealTet b hp
  · intro hq
    refine ⟨transH (-b) q, ?_, by ext <;> simp [transH]⟩
    have := transH_mem_idealTet (-b) hq
    simpa [Option.map_map, Function.comp_def] using this

end QOU.HyperbolicVolume
