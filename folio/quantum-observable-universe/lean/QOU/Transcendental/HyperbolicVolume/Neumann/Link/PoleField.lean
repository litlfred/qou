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

/-!
# The exact 2-form that compares two frame fields

For two maps `β, σ` to `SL(2, ℂ)` and `v = σ⁻¹ β`, `poleField ψ k β σ` is the vector field of the 2-form `tr(β⁻¹dβ ∧ v⁻¹dv)` plus four times
the radial 2-form of `k v`.

Archimedean step: T3 poleField_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- **The field that compares two frame fields.** -/
noncomputable def poleField (ψ : ℝ → ℝ) (k : SL2C) (β σ : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (i : Fin 3) : ℂ :=
  mixedField β (fun q => (σ q)⁻¹ * β q) p i + 4 * sphereField ψ (fun q => quat (k * ((σ q)⁻¹ * β q))) p i

theorem sl_inv_neg (g : SL2C) : (-g)⁻¹ = -g⁻¹ := inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])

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

/-- **The field is a 2-form.** -/
theorem poleField_of_comp {ψ : ℝ → ℝ} (k γ : SL2C) {s₁ s₂ s₃ s₄ β β' σ σ' : (Fin 3 → ℝ) → SL2C} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ}
    {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)} {p : Fin 3 → ℝ} (hφ : HasFDerivAt φ L p) (hβ' : IsLift s₁ (φ p) β') (hσ' : IsLift s₂ (φ p) σ')
    (hβ : IsLift s₃ p β) (hσ : IsLift s₄ p σ) (h : ∀ᶠ q in 𝓝 p, β' (φ q) = γ * β q) (h' : ∀ᶠ q in 𝓝 p, σ' (φ q) = γ * σ q) (i : Fin 3) :
    (L.det : ℂ) * poleField ψ k β' σ' (φ p) i = ∑ j, (L (Pi.single j 1) i : ℂ) * poleField ψ k β σ p j := by
  have h2 : ∀ᶠ q in 𝓝 p, (σ' (φ q))⁻¹ * β' (φ q) = 1 * ((σ q)⁻¹ * β q) := by
    filter_upwards [h, h'] with q e1 e2; rw [e1, e2]; group
  have hd : ∀ {s p : _} {β : (Fin 3 → ℝ) → SL2C}, IsLift s p β → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun h i j =>
    (h.contDiffAt i j).differentiableAt (by norm_num)
  have e1 := mixedField_of_comp γ 1 hφ (hd hβ') (hd hβ) h (hd (hβ'.inv_mul hσ')) (hd (hβ.inv_mul hσ)) h2 i
  have e2 := sphereField_of_comp (ψ := ψ) (X' := fun q => quat (k * ((σ' q)⁻¹ * β' q))) (X := fun q => quat (k * ((σ q)⁻¹ * β q))) hφ
    (fun i => (contDiffAt_quat ((hβ'.inv_mul hσ').mul_left k).contDiffAt i).differentiableAt (by norm_num))
    (h2.mono fun q hq => by simp only [hq, one_mul]) i
  simp only [poleField, mul_add, Finset.sum_add_distrib]
  rw [e1]
  congr 1
  rw [show (L.det : ℂ) * (4 * sphereField ψ (fun q => quat (k * ((σ' q)⁻¹ * β' q))) (φ p) i) =
    4 * ((L.det : ℂ) * sphereField ψ (fun q => quat (k * ((σ' q)⁻¹ * β' q))) (φ p) i) by ring, e2, Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem contDiffAt_poleField {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (k : SL2C) {s s' β σ : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hβ : IsLift s p β) (hσ : IsLift s' p σ) (i : Fin 3) : ContDiffAt ℝ 1 (fun q => poleField ψ k β σ q i) p :=
  (contDiffAt_mixedField hβ.contDiffAt (hβ.inv_mul hσ).contDiffAt i).add
    (contDiffAt_const.mul (contDiffAt_sphereField hψ (contDiffAt_quat ((hβ.inv_mul hσ).mul_left k).contDiffAt) i))

end QOU.HyperbolicVolume.Neumann
