import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity

/-!
# The mean linking number of long orbits: `smallChart_null`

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

omit [CompactSpace M] in
/-- A null set of a small chart is a null set of the manifold. -/
lemma smallChart_null (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) {N : Set R3} (hN : volume N = 0) :
    ν (k.source ∩ k ⁻¹' N) = 0 := by
  have h1 : volume (toMeasurable volume N) = 0 := by rw [measure_toMeasurable, hN]
  have hkm : AEMeasurable k (ν.restrict k.source) :=
    k.continuousOn.aemeasurable k.open_source.measurableSet
  have h2 : ((ν.restrict k.source).map k) (toMeasurable volume N) = 0 := by
    rw [map_chart_eq hν hk hx]
    exact withDensity_absolutelyContinuous _ _ h1
  rw [Measure.map_apply_of_aemeasurable hkm (measurableSet_toMeasurable _ _)] at h2
  have h3 : ν.restrict k.source (k ⁻¹' N) = 0 :=
    measure_mono_null (preimage_mono (subset_toMeasurable _ _)) h2
  rwa [Measure.restrict_apply' k.open_source.measurableSet, inter_comm] at h3

end

end MathlibExt.KhesinClosed
