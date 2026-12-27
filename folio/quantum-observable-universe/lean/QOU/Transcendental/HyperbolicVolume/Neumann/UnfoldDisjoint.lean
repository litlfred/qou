import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# The integral of an invariant form with support in the translates of a set

Let `f dx ∧ dy ∧ dt` be invariant under `Γ`, with support in the translates of a set `N` that is disjoint from its translates. Then the
integral over a fundamental domain is the integral over `N`.

Archimedean step: T3 setIntegral_eq_of_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral over a fundamental domain is the integral over `N`.** -/
theorem setIntegral_eq_of_disjoint {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {f : (Fin 3 → ℝ) → ℂ}
    (hf : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * f (γ • p) = (p 2 : ℂ) ^ 3 * f p)
    {N : Set (Fin 3 → ℝ)} (hN : MeasurableSet N) (hNU : N ⊆ upperHalfSpace) (hdis : ∀ γ : Γ, ∀ p ∈ N, γ • p ∈ N → γ = 1)
    (hsupp : ∀ p ∈ upperHalfSpace, f p ≠ 0 → ∃ γ : Γ, γ • p ∈ N) (hi : IntegrableOn f N) : ∫ p in D, f p = ∫ p in N, f p := by
  let F : (Fin 3 → ℝ) → ℂ := fun p => (p 2 : ℂ) ^ 3 * f p
  have hlt : ∀ E : Set (Fin 3 → ℝ), ∀ᵐ p ∂(volume.restrict E), hypDensity p < ⊤ := fun E =>
    Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hr : ∀ E : Set (Fin 3 → ℝ), hypVolume.restrict E = (volume.restrict E).withDensity hypDensity := fun E =>
    restrict_withDensity' E _
  have hae : ∀ E ⊆ upperHalfSpace, (fun p => (hypDensity p).toReal • F p) =ᵐ[volume.restrict E] f := fun E hE => by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hE (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    simp only [F]
    push_cast
    field_simp
  have hint : ∀ E ⊆ upperHalfSpace, ∫ p in E, f p = ∫ p in E, F p ∂hypVolume := fun E hE => by
    rw [hr, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity (hlt E)]
    exact (integral_congr_ae (hae E hE)).symm
  have hon : IntegrableOn F N hypVolume := by
    rw [IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity (hlt N)]
    exact (integrable_congr (hae N hNU)).2 hi
  rw [hint D hD, hint N hNU, ← integral_indicator hN]
  refine (integral_eq_setIntegral_of_hasSum h ((integrable_indicator_iff hN).2 hon) ?_).symm
  filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p hp
  have hF : ∀ γ : Γ, F (γ • p) = F p := fun γ => hf γ p hp
  by_cases h0 : ∃ γ : Γ, γ • p ∈ N
  · obtain ⟨γ, hγ⟩ := h0
    have h1 := hasSum_single (f := fun g : Γ => N.indicator F (g⁻¹ • p)) γ⁻¹ fun g hg => by
      refine indicator_of_notMem (fun hc => hg ?_) _
      have h2 := hdis (g⁻¹ * γ⁻¹) (γ • p) hγ (by rw [smul_smul, inv_mul_cancel_right]; exact hc)
      exact inv_mul_eq_one.1 h2
    simp only [inv_inv] at h1
    rwa [indicator_of_mem hγ, hF] at h1
  · have h2 : f p = 0 := by
      by_contra hc
      exact h0 (hsupp p hp hc)
    have h3 : (fun g : Γ => N.indicator F (g⁻¹ • p)) = fun _ => 0 := funext fun g => indicator_of_notMem (fun hc => h0 ⟨_, hc⟩) _
    rw [h3]
    have h4 : F p = 0 := by simp only [F, h2, mul_zero]
    rw [h4]
    exact hasSum_zero

end QOU.HyperbolicVolume.Neumann
