import QOU.Transcendental.HyperbolicVolume.Neumann.HypVolumeCompact

/-!
# A continuous invariant form with compact support modulo `Γ` is integrable

Archimedean step: T3 integrableOn_of_support
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Integrability over a fundamental domain.** -/
theorem integrableOn_of_support {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {f : (Fin 3 → ℝ) → ℂ} (hc : ContinuousOn f upperHalfSpace)
    (hf : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * f (γ • p) = (p 2 : ℂ) ^ 3 * f p)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    (hsupp : ∀ p ∈ upperHalfSpace, f p ≠ 0 → ∃ γ : Γ, γ • p ∈ K) : IntegrableOn f D := by
  let F : (Fin 3 → ℝ) → ℂ := fun p => (p 2 : ℂ) ^ 3 * f p
  have hlt : ∀ E : Set (Fin 3 → ℝ), ∀ᵐ p ∂(volume.restrict E), hypDensity p < ⊤ := fun E =>
    Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  have hr : ∀ E : Set (Fin 3 → ℝ), hypVolume.restrict E = (volume.restrict E).withDensity hypDensity := fun E =>
    restrict_withDensity' E _
  have hae : (fun p => (hypDensity p).toReal • F p) =ᵐ[volume.restrict D] f := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    simp only [F]
    push_cast
    field_simp
  suffices hF : IntegrableOn F D hypVolume by
    rw [IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity (hlt D)] at hF
    exact (integrable_congr hae).1 hF
  have hFc : ContinuousOn F upperHalfSpace :=
    ((Complex.continuous_ofReal.comp (continuous_apply 2)).pow 3).continuousOn.mul hc
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (hFc.mono hKU)
  let E : Set (Fin 3 → ℝ) := ⋃ γ : Γ, γ • K
  have hE : ∀ p ∈ upperHalfSpace, F p ≠ 0 → p ∈ E ∧ ‖F p‖ ≤ C := fun p hp h0 => by
    obtain ⟨γ, hγ⟩ := hsupp p hp (right_ne_zero_of_mul h0)
    refine ⟨mem_iUnion.2 ⟨γ⁻¹, mem_smul_set.2 ⟨_, hγ, inv_smul_smul γ p⟩⟩, ?_⟩
    rw [show F p = F (γ • p) from (hf γ p hp).symm]
    exact hC _ hγ
  have hEm : MeasurableSet E := MeasurableSet.iUnion fun γ => hK.measurableSet.const_smul γ
  have hvol : hypVolume (D ∩ E) ≠ ⊤ := by
    refine ne_top_of_le_ne_top (hypVolume_lt_top hK hKU).ne ?_
    rw [h.measure_eq_tsum K, inter_iUnion]
    refine (measure_iUnion_le _).trans (ENNReal.tsum_le_tsum fun γ => ?_)
    rw [inter_comm]
  have hUae : ∀ᵐ p ∂(hypVolume.restrict D), p ∈ upperHalfSpace :=
    ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)
  have h1 : IntegrableOn F (D ∩ E) hypVolume := by
    refine ⟨(hFc.aestronglyMeasurable (μ := hypVolume) measurableSet_upperHalfSpace).mono_set (inter_subset_left.trans hD),
      .restrict_of_bounded (C := max C 0) hvol.lt_top ?_⟩
    · filter_upwards [ae_restrict_of_ae_restrict_of_subset inter_subset_left hUae] with p hp
      by_cases h0 : F p = 0
      · rw [h0, norm_zero]; exact le_max_right _ _
      · exact (hE p hp h0).2.trans (le_max_left _ _)
  refine h1.of_ae_diff_eq_zero h.nullMeasurableSet ?_
  have h2 : ∀ᵐ p ∂hypVolume, p ∈ upperHalfSpace := by
    rw [ae_iff, hypVolume]
    change (volume.withDensity hypDensity) (upperHalfSpace : Set (Fin 3 → ℝ))ᶜ = 0
    rw [withDensity_apply _ measurableSet_upperHalfSpace.compl]
    refine (setLIntegral_congr_fun measurableSet_upperHalfSpace.compl fun p hp => ?_).trans lintegral_zero
    have h2 : p 2 ≤ 0 := not_lt.1 hp
    exact ENNReal.ofReal_of_nonpos (one_div_nonpos.2 ((show Odd 3 by decide).pow_nonpos h2))
  filter_upwards [h2] with p hp hpD
  by_contra h0
  exact hpD.2 ⟨hpD.1, (hE p hp h0).1⟩

end QOU.HyperbolicVolume.Neumann
