import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeOnCompact

/-!
# Gauges: ways to measure the speed of a curve: `IsGauge.on_ball`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 IsGauge.on_ball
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

omit [IsManifold I ∞ M] hI in
/-- On a ball of a smooth chart. -/
theorem IsGauge.on_ball {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : R3, nrm z ≤ R → ∀ v : R3,
      ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v := by
  have hK : IsCompact {z : R3 | nrm z ≤ R} := by
    refine Metric.isCompact_of_isClosed_isBounded
      (isClosed_le continuous_nrm continuous_const) ?_
    exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
      mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
  refine hK.induction_on (p := fun A => ∃ C : ℝ, 0 ≤ C ∧ ∀ z ∈ A, ∀ v : R3,
    ℓ (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) ≤ C * nrm v) ⟨0, le_rfl, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨C, hC, h⟩
    exact ⟨C, hC, fun u hu => h u (hst hu)⟩
  · rintro s t ⟨C, hC, h⟩ ⟨D, hD, h'⟩
    refine ⟨max C D, hC.trans (le_max_left _ _), fun u hu v => ?_⟩
    rcases hu with hu | hu
    · exact (h u hu v).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (nrm_nonneg _))
    · exact (h' u hu v).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (nrm_nonneg _))
  · intro z _
    obtain ⟨C, hC, h⟩ := hℓ.bound k hk z
    exact ⟨_, mem_nhdsWithin_of_mem_nhds h, C, hC, fun u hu => hu⟩

end

end MathlibExt.KhesinClosed
