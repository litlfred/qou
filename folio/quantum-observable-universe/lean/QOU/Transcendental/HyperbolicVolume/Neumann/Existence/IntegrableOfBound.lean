import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDomain

/-!
# A bounded density is integrable over a set of finite volume

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 integrableOn_of_bound
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- **A bounded density is integrable over a set of finite volume.** -/
theorem integrableOn_of_bound {κ : (Fin 3 → ℝ) → ℂ} (hc : ContinuousOn κ upperHalfSpace) {B : ℝ} (hB : ∀ y, ‖relDensity κ y‖ ≤ B)
    {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) (hvol : hypVolume D ≠ ⊤) : IntegrableOn κ D := by
  let F : (Fin 3 → ℝ) → ℂ := upperHalfSpace.indicator fun p => κ p * (p 2 : ℂ) ^ 3
  have hm : ∀ p ∈ upperHalfSpace, F p = κ p * (p 2 : ℂ) ^ 3 := fun p hp => indicator_of_mem hp _
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB (vecHomeo.symm ⟨![0, 0, 1], show (0 : ℝ) < 1 from one_pos⟩))
  have hb : ∀ p, ‖F p‖ ≤ B := fun p => by
    by_cases hp : p ∈ upperHalfSpace
    · have h1 := hB (vecHomeo.symm ⟨p, hp⟩)
      have h2 : coordPt (vecHomeo.symm ⟨p, hp⟩) = p := congrArg Subtype.val (vecHomeo.apply_symm_apply ⟨p, hp⟩)
      rw [relDensity, h2] at h1
      rw [hm p hp]; exact h1
    · rw [show F p = 0 from indicator_of_notMem hp _, norm_zero]; exact hB0
  have hmeas : AEStronglyMeasurable F hypVolume := by
    have h1 : ContinuousOn (fun p => κ p * (p 2 : ℂ) ^ 3) upperHalfSpace :=
      hc.mul ((Complex.continuous_ofReal.comp (continuous_apply 2)).pow 3).continuousOn
    exact (aestronglyMeasurable_indicator_iff measurableSet_upperHalfSpace).2 (h1.aestronglyMeasurable measurableSet_upperHalfSpace)
  have hF : IntegrableOn F D hypVolume := Measure.integrableOn_of_bounded hvol hmeas (Filter.Eventually.of_forall hb)
  have hlt : ∀ᵐ p ∂(volume.restrict D), hypDensity p < ⊤ := Filter.Eventually.of_forall fun p => ENNReal.ofReal_lt_top
  rw [IntegrableOn, show hypVolume.restrict D = (volume.restrict D).withDensity hypDensity from restrict_withDensity' D _,
    integrable_withDensity_iff_integrable_smul' measurable_hypDensity hlt] at hF
  refine hF.congr ?_
  filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
  have h5 : (0 : ℝ) < p 2 := h4
  rw [hm p h4, hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
  have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
  push_cast
  field_simp

end QOU.HyperbolicVolume.Neumann
