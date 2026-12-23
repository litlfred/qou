import QOU.Transcendental.HyperbolicVolume.Cone.LiftBMap

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `transH_mem_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `transH_mem_idealTet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem transH_mem_idealTet (b : ℂ) {v : Fin 4 → Option ℂ} {p : H3} (hp : p ∈ idealTet v) :
    transH b p ∈ idealTet (fun i => (v i).map (· + b)) := by
  obtain ⟨μ, hμ, h⟩ := hp
  refine ⟨μ, hμ, ?_⟩
  rw [liftH_transH, h, map_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [map_smul, liftB_map]

end QOU.HyperbolicVolume
