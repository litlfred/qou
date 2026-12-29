import QOU.Transcendental.HyperbolicVolume.Neumann.DensitySmul
import QOU.Transcendental.HyperbolicVolume.Neumann.LinkNull

/-!
# The complex volume does not depend on the fundamental domain

The integral of `i h ∧ e ∧ f` over `ℍ³/Γ` is defined with a fundamental domain. By `FrameField.IsDensity.smul` the form is invariant, and
the link has volume zero, so every fundamental domain gives the same value.

Archimedean step: T3 FrameField.IsDensity.setIntegral_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The integral of the density of a frame field over a fundamental domain** does not depend on the domain. -/
theorem FrameField.IsDensity.setIntegral_eq [Countable Γ] {S : FrameField Γ} {κ : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ)
    {D D' : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) (hD' : D' ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume)
    (h' : IsFundamentalDomain Γ D' hypVolume) :
    (∫ p in D, κ p) = (∫ p in D', κ p) ∧ (IntegrableOn κ D ↔ IntegrableOn κ D') := by
  let F : (Fin 3 → ℝ) → ℂ := (upperHalfSpace \ S.link).indicator fun p => κ p * (p 2 : ℂ) ^ 3
  have hm : ∀ p ∈ upperHalfSpace \ S.link, F p = κ p * (p 2 : ℂ) ^ 3 := fun p hp => indicator_of_mem hp _
  have hn : ∀ p ∉ upperHalfSpace \ S.link, F p = 0 := fun p hp => indicator_of_notMem hp _
  have hF : ∀ (γ : Γ) p, F (γ • p) = F p := fun γ p => by
    by_cases hp : p ∈ upperHalfSpace \ S.link
    · exact (hm _ (S.smul_mem γ.2 hp)).trans ((hκ.smul γ.2 hp).trans (hm p hp).symm)
    · refine (hn _ fun h1 => hp ?_).trans (hn p hp).symm
      have := S.smul_mem (γ⁻¹).2 h1
      rwa [Subgroup.coe_inv, Subgroup.smul_def, inv_smul_smul] at this
  have hlt : ∀ E : Set (Fin 3 → ℝ), ∀ᵐ p ∂(volume.restrict E), hypDensity p < ⊤ := fun E =>
    Filter.Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hr : ∀ E : Set (Fin 3 → ℝ), hypVolume.restrict E = (volume.restrict E).withDensity hypDensity := fun E =>
    restrict_withDensity' E _
  have hae : ∀ E ⊆ upperHalfSpace, (fun p => (hypDensity p).toReal • F p) =ᵐ[volume.restrict E] κ := fun E hE => by
    have h1 : ∀ᵐ p ∂(volume.restrict E), p ∉ S.link :=
      ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.1 S.volume_link)
    have h2 : ∀ᵐ p ∂(volume.restrict E), p ∈ upperHalfSpace :=
      ae_restrict_of_ae_restrict_of_subset hE (ae_restrict_mem measurableSet_upperHalfSpace)
    filter_upwards [h1, h2] with p h3 h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hm p ⟨h4, h3⟩, hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    push_cast
    field_simp
  have hint : ∀ E ⊆ upperHalfSpace, ∫ p in E, κ p = ∫ p in E, F p ∂hypVolume := fun E hE => by
    rw [hr, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity (hlt E)]
    exact (integral_congr_ae (hae E hE)).symm
  have hon : ∀ E ⊆ upperHalfSpace, IntegrableOn κ E ↔ IntegrableOn F E hypVolume := fun E hE => by
    rw [IntegrableOn, IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity (hlt E)]
    exact (integrable_congr (hae E hE)).symm
  exact ⟨by rw [hint D hD, hint D' hD', h.setIntegral_eq h' hF], by rw [hon D hD, hon D' hD', h.integrableOn_iff h' hF]⟩

end QOU.HyperbolicVolume.Neumann
