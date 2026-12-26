import QOU.Transcendental.HyperbolicVolume.Cone.SwapLLiftB

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `invH_mem_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `invH_mem_idealTet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem invH_mem_idealTet {v : Fin 4 → Option ℂ} {p : H3} (hp : p ∈ idealTet v) :
    invH p ∈ idealTet (bInv ∘ v) := by
  obtain ⟨μ, hμ, h⟩ := hp
  choose c hc hsw using fun i => swapL_liftB (v i)
  refine ⟨fun i => (‖p.z‖ ^ 2 + p.t ^ 2)⁻¹ * (μ i * c i),
    fun i => mul_nonneg (inv_nonneg.2 (rho_pos p).le) (mul_nonneg (hμ i) (hc i).le), ?_⟩
  rw [liftH_invH, h, map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [map_smul, hsw i, smul_smul, smul_smul, Function.comp_apply, mul_assoc]

end QOU.HyperbolicVolume
