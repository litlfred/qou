import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss.MeasurableEdge

/-!
# Random segments miss a curve

A random point of a chart is not on a given piecewise `C¹` curve, the segment from a point off the
curve to a random point misses the curve (`ae_rung_miss`), and so does the segment between two
independent random points (`ae_edge_miss`).

Archimedean step: T2 the cone over a curve is a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- **Random edges miss a curve.** -/
theorem ae_edge_miss (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π π' : Measure M}
    [IsProbabilityMeasure π] [IsProbabilityMeasure π'] (hπ : Rand ν k ρ c π)
    (hπ' : Rand ν k ρ c π') {e : ℝ → M} (he : PiecewiseC1 I e 1) :
    ∀ᵐ v ∂(π.prod π'), Apart e (cseg k (coo k ρ v.1) (coo k ρ v.2)) := by
  have hm := measurable_edge hk ρ
  have hS : MeasurableSet {v : M × M | Apart e (cseg k (coo k ρ v.1) (coo k ρ v.2))} :=
    measurableSet_apart (X := fun _ => e) (Y := fun v : M × M =>
      cseg k (coo k ρ v.1) (coo k ρ v.2)) (fun _ _ => measurable_const)
      (fun t _ => hm.comp (measurable_id.prodMk measurable_const))
      (fun _ => continuousOn_of_piecewise he) fun v =>
        (contMDiff_cseg hk _ _).continuous.continuousOn
  refine (Measure.ae_prod_mem_iff_ae_ae_mem hS).2 ?_
  filter_upwards [ae_coo hI hμ hν hk hc hπ (ae_coo_off hk he)] with x hx
  exact ae_rung_miss hI hμ hν hk hc hπ' he hx

end

end MathlibExt.KhesinClosed
