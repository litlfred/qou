import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap.MixedSwap

/-!
# The 2-form that compares two frame fields changes the sign with the order

Archimedean step: T3 poleField_swap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- **The other order gives the other sign.** -/
theorem poleField_swap {ψ : ℝ → ℝ} {k : SL2C} (hk : IsUnitary k) {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hσ : IsLift s' p σ) (hu : ∀ᶠ q in 𝓝 p, IsUnitary ((σ q)⁻¹ * β q)) (i : Fin 3) :
    poleField ψ k⁻¹ σ β p i = -poleField ψ k β σ p i := by
  have h1 : (fun q => k⁻¹ * ((β q)⁻¹ * σ q)) = fun q => k⁻¹ * ((k * ((σ q)⁻¹ * β q))⁻¹ * k) := funext fun q => by group
  have h2 := sphereCoeff_conj_inv (ψ := ψ) hk (v := fun q => k * ((σ q)⁻¹ * β q)) (p := p)
    (fun i j => (((hβ.inv_mul hσ).mul_left k).contDiffAt i j).differentiableAt (by norm_num)) (hu.mono fun q hq => hk.mul hq)
  have h3 : (fun q => quat (k⁻¹ * ((β q)⁻¹ * σ q))) = fun q => quat (k⁻¹ * ((k * ((σ q)⁻¹ * β q))⁻¹ * k)) := funext fun q => congrArg quat (congrFun h1 q)
  have h4 : mixedField σ (fun q => (β q)⁻¹ * σ q) p i = -mixedField β (fun q => (σ q)⁻¹ * β q) p i := by
    fin_cases i
    exacts [mixed_swap hβ hσ _ _, mixed_swap hβ hσ _ _, mixed_swap hβ hσ _ _]
  have h5 : sphereField ψ (fun q => quat (k⁻¹ * ((β q)⁻¹ * σ q))) p i = -sphereField ψ (fun q => quat (k * ((σ q)⁻¹ * β q))) p i := by
    rw [h3]
    fin_cases i
    exacts [(congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _), (congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _),
      (congrArg Complex.ofReal (h2 _ _)).trans (Complex.ofReal_neg _)]
  simp only [poleField, h4, h5]
  ring

end QOU.HyperbolicVolume.Neumann
