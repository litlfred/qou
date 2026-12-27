import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeNear

/-!
# Gauges: ways to measure the speed of a curve: `IsGauge.on_compact`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 IsGauge.on_compact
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

/-- On a compact set of an extended chart. -/
theorem IsGauge.on_compact {x₀ : M} {K : Set KhesinCorrected.E3} (hK : IsCompact K)
    (hKt : ∀ u ∈ K, (extChartAt I x₀).target ∈ 𝓝 u) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ u ∈ K, ∀ v : KhesinCorrected.E3,
      ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖ := by
  refine hK.induction_on (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ u ∈ A, ∀ v : KhesinCorrected.E3,
    ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
  · intro u hu
    obtain ⟨C, hC, h⟩ := hℓ.near hI (hKt u hu)
    exact ⟨_, mem_nhdsWithin_of_mem_nhds h, C, hC, fun u hu => hu⟩

end

end MathlibExt.KhesinClosed
