import QOU.Transcendental.HyperbolicVolume.Neumann.IntegrableUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# Unfolding a finite sum of integrals over a fundamental domain

Let each `f k` be an invariant density with support in the translates of a set `N k` that is disjoint from its translates. Then the integral
of the sum over a fundamental domain is the sum of the integrals of `f k` over `N k`.

Archimedean step: T3 setIntegral_sum_eq_of_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral of a sum over a fundamental domain.** -/
theorem setIntegral_sum_eq_of_disjoint {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {κ : Type*} [Fintype κ] {f : κ → (Fin 3 → ℝ) → ℂ}
    (hf : ∀ k, ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * f k (γ • p) = (p 2 : ℂ) ^ 3 * f k p)
    {N : κ → Set (Fin 3 → ℝ)} (hN : ∀ k, MeasurableSet (N k)) (hNU : ∀ k, N k ⊆ upperHalfSpace)
    (hdis : ∀ k, ∀ γ : Γ, ∀ p ∈ N k, γ • p ∈ N k → γ = 1)
    (hsupp : ∀ k, ∀ p ∈ upperHalfSpace, f k p ≠ 0 → ∃ γ : Γ, γ • p ∈ N k) (hi : ∀ k, IntegrableOn (f k) (N k)) :
    IntegrableOn (fun p => ∑ k, f k p) D ∧ ∫ p in D, ∑ k, f k p = ∑ k, ∫ p in N k, f k p := by
  let T : ((Fin 3 → ℝ) → ℂ) → (Fin 3 → ℝ) → ℂ := fun f p => (p 2 : ℂ) ^ 3 * f p
  have hlt : ∀ E : Set (Fin 3 → ℝ), ∀ᵐ p ∂(volume.restrict E), hypDensity p < ⊤ := fun E =>
    Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hr : ∀ E : Set (Fin 3 → ℝ), hypVolume.restrict E = (volume.restrict E).withDensity hypDensity := fun E =>
    restrict_withDensity' E _
  have hae : ∀ f, ∀ E ⊆ upperHalfSpace, (fun p => (hypDensity p).toReal • T f p) =ᵐ[volume.restrict E] f := fun f E hE => by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hE (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    simp only [T]
    push_cast
    field_simp
  have hint : ∀ f, ∀ E ⊆ upperHalfSpace, ∫ p in E, f p = ∫ p in E, T f p ∂hypVolume := fun f E hE => by
    rw [hr, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity (hlt E)]
    exact (integral_congr_ae (hae f E hE)).symm
  have hon : ∀ k, IntegrableOn (T (f k)) (N k) hypVolume := fun k => by
    rw [IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity (hlt (N k))]
    exact (integrable_congr (hae (f k) (N k) (hNU k))).2 (hi k)
  have hon' : ∀ k, Integrable ((N k).indicator (T (f k))) hypVolume := fun k => (integrable_indicator_iff (hN k)).2 (hon k)
  have key : ∀ᵐ p ∂(hypVolume.restrict D), HasSum (fun g : Γ => ∑ k, (N k).indicator (T (f k)) (g⁻¹ • p)) (T (fun p => ∑ k, f k p) p) := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p hp
    rw [show T (fun p => ∑ k, f k p) p = ∑ k, T (f k) p from Finset.mul_sum _ _ _]
    refine hasSum_sum fun k _ => ?_
    have hF : ∀ γ : Γ, T (f k) (γ • p) = T (f k) p := fun γ => hf k γ p hp
    by_cases h0 : ∃ γ : Γ, γ • p ∈ N k
    · obtain ⟨γ, hγ⟩ := h0
      have h1 := hasSum_single (f := fun g : Γ => (N k).indicator (T (f k)) (g⁻¹ • p)) γ⁻¹ fun g hg => by
        refine indicator_of_notMem (fun hc => hg ?_) _
        have h2 := hdis k (g⁻¹ * γ⁻¹) (γ • p) hγ (by rw [smul_smul, inv_mul_cancel_right]; exact hc)
        exact inv_mul_eq_one.1 h2
      simp only [inv_inv] at h1
      rwa [indicator_of_mem hγ, hF] at h1
    · have h2 : f k p = 0 := by
        by_contra hc
        exact h0 (hsupp k p hp hc)
      have h3 : (fun g : Γ => (N k).indicator (T (f k)) (g⁻¹ • p)) = fun _ => 0 :=
        funext fun g => indicator_of_notMem (fun hc => h0 ⟨_, hc⟩) _
      rw [h3, show T (f k) p = 0 by simp only [T, h2, mul_zero]]
      exact hasSum_zero
  refine ⟨?_, ?_⟩
  · have h1 := integrableOn_of_hasSum h (integrable_finset_sum _ fun k _ => hon' k) key
    rw [IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity (hlt D)] at h1
    exact (integrable_congr (hae _ D hD)).1 h1
  · rw [hint _ D hD, Finset.sum_congr rfl fun k _ => (hint (f k) (N k) (hNU k)).trans (integral_indicator (hN k)).symm,
      ← integral_finset_sum _ fun k _ => hon' k]
    exact (integral_eq_setIntegral_of_hasSum h (integrable_finset_sum _ fun k _ => hon' k) key).symm

end QOU.HyperbolicVolume.Neumann
