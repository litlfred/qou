import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeOnBall

/-!
# Gauges: ways to measure the speed of a curve: `IsGauge.field`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 IsGauge.field
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {ℓ : Gauge I M}
    (hℓ : IsGauge ℓ)
include hI hℓ

/-- **A smooth field is bounded in every gauge.** -/
theorem IsGauge.field [CompactSpace M] {ξ : Field I M} (hξ : SmoothField ∞ ξ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x, ℓ x (ξ x) ≤ C := by
  have key := isCompact_univ.induction_on (X := M)
    (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ A, ℓ x (ξ x) ≤ C) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · obtain ⟨C, hC, h⟩ := key
    exact ⟨C, hC, fun x => h x (mem_univ x)⟩
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu).trans (le_max_left _ _)
    · exact (h' u hu).trans (le_max_right _ _)
  · intro x₀ _
    have ht := target_mem_nhds (hI x₀)
    obtain ⟨C, hC, h⟩ := hℓ.near hI ht
    have h1 : ContinuousAt (coord ξ x₀) (extChartAt I x₀ x₀) :=
      (hξ x₀).continuousOn.continuousAt ht
    have h2 := h1.norm.eventually (gt_mem_nhds (lt_add_one _))
    have h3 := (continuousAt_extChartAt (I := I) x₀).eventually (h.and h2)
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (inter_mem h3 (extChartAt_source_mem_nhds (I := I) x₀)),
      C * (‖coord ξ x₀ (extChartAt I x₀ x₀)‖ + 1), by positivity, fun x hx => ?_⟩
    have h4 := hx.1.1 (coord ξ x₀ (extChartAt I x₀ x))
    have h5 : chartVec x₀ (extChartAt I x₀ x) (coord ξ x₀ (extChartAt I x₀ x)) =
        ξ ((extChartAt I x₀).symm (extChartAt I x₀ x)) :=
      chartVec_mfderiv ((extChartAt I x₀).map_source hx.2) _
    rw [h5, (extChartAt I x₀).left_inv hx.2] at h4
    exact h4.trans (mul_le_mul_of_nonneg_left hx.1.2.le hC)

end

end MathlibExt.KhesinClosed
