import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss.AeSegMiss

/-!
# Random segments miss a curve: `ae_coo`

One step towards `ae_edge_miss`; see `RandomMiss.lean`.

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

omit [CompactSpace M] in
/-- A property of almost all points of the chart holds for almost all random points. -/
lemma ae_coo (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π : Measure M} (hπ : Rand ν k ρ c π)
    {Q : R3 → Prop} (hQ : ∀ᵐ z : R3, Q z) : ∀ᵐ x ∂π, Q (coo k ρ x) := by
  obtain ⟨C, -, h⟩ := map_coord_le hI hμ hν hk ρ hc
  have h1 : ∀ᵐ z ∂(π.map (coo k ρ)), Q z := by
    have h2 : π.map (coo k ρ) ≪ (volume : Measure R3) :=
      (Measure.absolutelyContinuous_of_le (h π hπ ρ le_rfl)).trans
        ((Measure.smul_absolutelyContinuous).trans Measure.absolutelyContinuous_restrict)
    exact h2.ae_le hQ
  exact ae_of_ae_map measurable_coo.aemeasurable h1

end

end MathlibExt.KhesinClosed
