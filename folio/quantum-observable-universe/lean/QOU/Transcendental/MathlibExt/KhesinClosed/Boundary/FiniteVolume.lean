import QOU.Transcendental.MathlibExt.KhesinCorrected

/-!
# A compact manifold has finite volume, with or without boundary

`isFiniteMeasure_volume'`: on a compact manifold with corners the measure of a volume form is
finite. Near any point, interior or boundary, the chart at that point sends a small neighbourhood
into a ball whose closure meets the model range in a compact subset of the chart's target, where
the density is bounded. This drops the interior hypothesis of `isFiniteMeasure_volume`.

Archimedean step: T2 Lebesgue measure of a ball
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- **A compact manifold with corners has finite volume.** -/
theorem isFiniteMeasure_volume' [CompactSpace M] (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) : IsFiniteMeasure ν := by
  haveI : IsLocallyFiniteMeasure ν := ⟨fun x => by
    set e := extChartAt I x
    set f : KhesinCorrected.E3 → ℝ := fun u => |coeff3 μ x (EuclideanSpace.single 0 1)
      (EuclideanSpace.single 1 1) (EuclideanSpace.single 2 1) u|
    have hf : ContinuousOn f e.target :=
      ((hμ.smooth x _ _ _).continuousOn).abs
    obtain ⟨r, hr, hrt⟩ := Metric.mem_nhdsWithin_iff.1 (extChartAt_target_mem_nhdsWithin (I := I) x)
    set B := Metric.ball (e x) (r / 2)
    have hK : IsCompact (Metric.closedBall (e x) (r / 2) ∩ range I) :=
      (isCompact_closedBall _ _).inter_right I.isClosed_range
    have hKt : Metric.closedBall (e x) (r / 2) ∩ range I ⊆ e.target := fun u hu =>
      hrt ⟨Metric.closedBall_subset_ball (by linarith) hu.1, hu.2⟩
    obtain ⟨D, hD⟩ := hK.exists_bound_of_continuousOn (hf.mono hKt)
    have hS : MeasurableSet e.source := (isOpen_extChartAt_source (I := I) x).measurableSet
    have hem : AEMeasurable e (ν.restrict e.source) :=
      (continuousOn_extChartAt (I := I) x).aemeasurable hS
    refine ⟨e.source ∩ e ⁻¹' B, ?_, ?_⟩
    · exact (continuousOn_extChartAt (I := I) x).isOpen_inter_preimage (isOpen_extChartAt_source (I := I) x)
        Metric.isOpen_ball |>.mem_nhds ⟨mem_extChartAt_source x, Metric.mem_ball_self (by linarith)⟩
    have h1 : ν (e.source ∩ e ⁻¹' B) = ((ν.restrict e.source).map e) B := by
      rw [Measure.map_apply_of_aemeasurable hem Metric.isOpen_ball.measurableSet,
        Measure.restrict_apply' hS, inter_comm]
    rw [h1, hν x, withDensity_apply _ Metric.isOpen_ball.measurableSet,
      Measure.restrict_restrict Metric.isOpen_ball.measurableSet]
    refine (setLIntegral_mono (g := fun _ => ENNReal.ofReal D) measurable_const
      fun z hz => ENNReal.ofReal_le_ofReal ?_).trans_lt ?_
    · have := hD z ⟨Metric.ball_subset_closedBall hz.1,
        extChartAt_target_subset_range (I := I) x hz.2⟩
      simpa [f, Real.norm_eq_abs] using this
    rw [setLIntegral_const]
    exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top
      ((measure_mono inter_subset_left).trans_lt Metric.isBounded_ball.measure_lt_top)⟩
  infer_instance

end MathlibExt.KhesinClosed
