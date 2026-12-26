import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldCongr
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSphereField

/-!
# The radial field of a map to the rotation group

Archimedean step: T3 sphereField_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

/-- **The field does not depend on the lift.** -/
theorem sphereField_of_lift {ψ : ℝ → ℝ} (hψ : ∀ t, ψ (-t) = -ψ t) (p : Fin 3 → ℝ) (β β' : (Fin 3 → ℝ) → SL2C)
    (h : (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) :
    sphereField ψ (fun q => quat (β' q)) p = sphereField ψ (fun q => quat (β q)) p := by
  rcases h with h | h
  · exact sphereField_congr (h.mono fun q hq => by rw [hq])
  · refine (sphereField_congr (Y := fun q => -quat (β q)) (h.mono fun q hq => by rw [hq, quat_neg])).trans (sphereField_neg hψ _ p)

end QOU.HyperbolicVolume.Neumann
