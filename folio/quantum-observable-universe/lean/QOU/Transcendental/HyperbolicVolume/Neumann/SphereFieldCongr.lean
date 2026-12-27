import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction

/-!
# The radial field depends on the germ of the map

Archimedean step: T3 sphereField_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

theorem sphereField_congr {ψ : ℝ → ℝ} {X Y : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ} (h : ∀ᶠ q in 𝓝 p, X q = Y q) :
    sphereField ψ X p = sphereField ψ Y p := by
  have e : ∀ k, dX X p k = dX Y p k := fun k => funext fun i => by
    have h1 : (fun q => X q i) =ᶠ[𝓝 p] fun q => Y q i := h.mono fun q hq => congrFun hq i
    simp only [dX, h1.fderiv_eq]
  simp only [sphereField, sphereCoeff, e, h.self_of_nhds]

end QOU.HyperbolicVolume.Neumann
