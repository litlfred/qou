import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv.DensityMulLeft

/-!
# The density of an equivariant frame is invariant

Archimedean step: T1 density_smul_of_equivariant
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Invariance of the density**, relative to the hyperbolic volume, for a frame that is equivariant near a point. -/
theorem density_smul_of_equivariant {u : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u (γ • q)) (γ * u q)) :
    density β' (γ • p) * ((γ • p) 2 : ℂ) ^ 3 = density β p * (p 2 : ℂ) ^ 3 := by
  have h2 : IsLift (fun q => γ * u q) p fun q => γ * β q := ⟨fun i j => by
    have e : (fun q => (γ * β q) i j) = fun q => γ i 0 * β q 0 j + γ i 1 * β q 1 j := funext fun q => mul_entry _ _ _ _
    rw [e]
    exact (contDiffAt_const.mul (h.contDiffAt 0 j)).add (contDiffAt_const.mul (h.contDiffAt 1 j)), h.same.mono fun q hq => hq.mul_left γ⟩
  have := density_smul_of_lift hp h2 h' hu
  rw [density_mul_left γ h] at this
  linear_combination this

end QOU.HyperbolicVolume.Neumann
