import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# `density_mul_left`

Archimedean step: T1 density_mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The factor of the volume form in the derivative of the radial form. -/
noncomputable def radialFactor (ψ : ℝ → ℝ) (t : ℝ) : ℝ := 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t

theorem density_mul_left (k : SL2C) {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {s : (Fin 3 → ℝ) → SL2C} (h : IsLift s p β) :
    density (fun q => k * β q) p = density β p := by
  have h1 := density_of_comp (β := β) (β' := fun q => k * β q) (φ := fun q => q) k (hasFDerivAt_id p)
    (fun i j => ((h.mul_left k).contDiffAt i j).differentiableAt (by norm_num)) (fun i j => (h.contDiffAt i j).differentiableAt (by norm_num))
    (Eventually.of_forall fun q => rfl)
  rw [h1, ContinuousLinearMap.det, ContinuousLinearMap.coe_id, LinearMap.det_id]
  simp

end QOU.HyperbolicVolume.Neumann
