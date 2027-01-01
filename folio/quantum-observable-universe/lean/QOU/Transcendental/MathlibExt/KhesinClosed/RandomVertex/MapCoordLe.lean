import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.MeasurableCoo

/-!
# Random points of a chart: `map_coord_le`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A measure in a ball of a chart that is at most `c` times the volume. -/
structure Rand {M : Type*} [TopologicalSpace M] [MeasurableSpace M] (ν : Measure M)
    (k : OpenPartialHomeomorph M R3) (ρ : ℝ) (c : ℝ≥0∞) (π : Measure M) : Prop where
  le : ∀ A, MeasurableSet A → π A ≤ c * ν A
  ball : ∀ᵐ x ∂π, x ∈ chartCBall k ρ

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

omit [T2Space M] in
/-- **The density of a random point in the chart.** -/
theorem map_coord_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (ρ : ℝ) {c : ℝ≥0∞} (hc : c ≠ ⊤) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ π : Measure M, Rand ν k ρ c π → ∀ r, ρ ≤ r →
        π.map (coo k ρ) ≤ C • volume.restrict (Metric.closedBall 0 r) := by
  obtain ⟨C, hC, h⟩ := exists_density_le hI hμ hν hk ρ
  refine ⟨c * C, ENNReal.mul_ne_top hc hC, fun π hπ r hr => Measure.le_iff.2 fun A hA => ?_⟩
  rw [Measure.map_apply measurable_coo hA, Measure.smul_apply, Measure.restrict_apply hA,
    smul_eq_mul]
  have hB : MeasurableSet (A ∩ Metric.closedBall (0 : R3) r) :=
    hA.inter Metric.isClosed_closedBall.measurableSet
  have h1 := measurableSet_chart_preimage k ρ hB
  have h2 : π (coo k ρ ⁻¹' A) ≤
      π (k.source ∩ k ⁻¹' ((A ∩ Metric.closedBall (0 : R3) r) ∩ {z | nrm z ≤ ρ})) := by
    refine measure_mono_ae ?_
    filter_upwards [hπ.ball] with x hx hxA
    have h3 : coo k ρ x ∈ A := hxA
    rw [coo_of_mem hx] at h3
    refine ⟨hx.1, ⟨h3, ?_⟩, hx.2⟩
    rw [mem_closedBall_zero_iff]
    exact (norm_le_nrm _).trans (le_trans hx.2 hr)
  refine h2.trans ((hπ.le _ h1).trans ?_)
  rw [mul_assoc]
  exact mul_le_mul_right (h _ hB) _

end

end MathlibExt.KhesinClosed
