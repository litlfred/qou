import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSphereField
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldComp
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivLift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.BraidsAndKnots.NeumannFrames.SlInvNeg

/-!
# `poleField_of_lift`

The field does not depend on the signs of the lifts.

Archimedean step: T1 poleField_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- **The field does not depend on the signs of the lifts.** -/
theorem poleField_of_lift {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) (k : SL2C) {s s' β β' σ σ' : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hβ' : IsLift s p β') (hσ : IsLift s' p σ) (hσ' : IsLift s' p σ') : poleField ψ k β' σ' p = poleField ψ k β σ p := by
  have h1 := hβ.eq_or_neg hβ'
  have h2 := (hβ.inv_mul hσ).eq_or_neg (hβ'.inv_mul hσ')
  have h3 := ((hβ.inv_mul hσ).mul_left k).eq_or_neg ((hβ'.inv_mul hσ').mul_left k)
  funext i
  simp only [poleField]
  rw [show mixedField β' (fun q => (σ' q)⁻¹ * β' q) p = mixedField β (fun q => (σ q)⁻¹ * β q) p by
    simp only [mixedField, mixed, logDeriv_of_lift p _ _ h1, logDeriv_of_lift p _ _ h2], sphereField_of_lift hodd p _ _ h3]

end QOU.HyperbolicVolume.Neumann
