import QOU.Transcendental.HyperbolicVolume.Cone.InvHInvH

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `invH_image_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `invH_image_idealTet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem invH_image_idealTet (v : Fin 4 → Option ℂ) : invH '' idealTet v = idealTet (bInv ∘ v) := by
  ext q; constructor
  · rintro ⟨p, hp, rfl⟩; exact invH_mem_idealTet hp
  · intro hq
    refine ⟨invH q, ?_, invH_invH q⟩
    have := invH_mem_idealTet hq
    rwa [← Function.comp_assoc, show bInv ∘ bInv = id from funext bInv_bInv,
      Function.id_comp] at this

end QOU.HyperbolicVolume
