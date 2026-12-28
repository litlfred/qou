import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss.AeCoo

/-!
# Random segments miss a curve: `ae_rung_miss`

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
/-- **Random rungs miss a curve.** -/
lemma ae_rung_miss (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {c : ℝ≥0∞} (hc : c ≠ ⊤) {π : Measure M} (hπ : Rand ν k ρ c π)
    {e : ℝ → M} (he : PiecewiseC1 I e 1) {p : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, e t ≠ k.symm p) :
    ∀ᵐ x ∂π, Apart e (cseg k p (coo k ρ x)) :=
  ae_coo hI hμ hν hk hc hπ (ae_seg_miss hk he hp)

end

end MathlibExt.KhesinClosed
