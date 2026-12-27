import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.SmallChartNull

/-!
# The mean linking number of long orbits: `isFiniteMeasure_volume`

One step towards `exists_unit_limit`; see `UnitLimit.lean`.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- The volume of a compact manifold is finite. -/
theorem isFiniteMeasure_volume (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) : IsFiniteMeasure ν := by
  haveI : IsLocallyFiniteMeasure ν := ⟨fun x => by
    obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI x) (univ_mem (α := M))
    let U : Set R3 := Metric.ball (k x) 1
    refine ⟨k.source ∩ k ⁻¹' U, (k.isOpen_inter_preimage Metric.isOpen_ball).mem_nhds
      ⟨hm, Metric.mem_ball_self one_pos⟩, ?_⟩
    have hkm : AEMeasurable k (ν.restrict k.source) :=
      k.continuousOn.aemeasurable k.open_source.measurableSet
    have h1 : ν (k.source ∩ k ⁻¹' U) = ((ν.restrict k.source).map k) U := by
      rw [Measure.map_apply_of_aemeasurable hkm Metric.isOpen_ball.measurableSet,
        Measure.restrict_apply' k.open_source.measurableSet, inter_comm]
    obtain ⟨D, hD⟩ := (isCompact_closedBall (k x) 1).exists_bound_of_continuousOn
      (continuous_chartDensity hk hμ).continuousOn
    rw [h1, map_chart_eq hν hk hx, withDensity_apply _ Metric.isOpen_ball.measurableSet]
    refine (setLIntegral_mono measurable_const fun z hz => ENNReal.ofReal_le_ofReal
      (hD z (Metric.ball_subset_closedBall hz))).trans_lt ?_
    rw [setLIntegral_const]
    exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top Metric.isBounded_ball.measure_lt_top⟩
  infer_instance

end

end MathlibExt.KhesinClosed
