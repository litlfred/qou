import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldCongr

/-!
# The radial field of the opposite map

Archimedean step: T3 sphereField_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

theorem sphereField_neg {ψ : ℝ → ℝ} (hψ : ∀ t, ψ (-t) = -ψ t) (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (p : Fin 3 → ℝ) :
    sphereField ψ (fun q => -X q) p = sphereField ψ X p := by
  have e : ∀ k, dX (fun q => -X q) p k = -dX X p k := fun k => funext fun i => by
    show fderiv ℝ (fun q => -X q i) p (Pi.single k 1) = -(fderiv ℝ (fun q => X q i) p (Pi.single k 1))
    rw [fderiv_fun_neg]; rfl
  have h1 : ∀ k l, sphereCoeff ψ (fun q => -X q) k l p = sphereCoeff ψ X k l p := fun k l => by
    simp only [sphereCoeff, e, Pi.neg_apply, hψ, tri, tail, vec_zero, vec_one, vec_two]; ring
  simp only [sphereField, h1]

end QOU.HyperbolicVolume.Neumann
