import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss.AeRungMiss

/-!
# Random segments miss a curve: `measurable_edge`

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

omit [CompactSpace M] [IsManifold I ∞ M] in
lemma measurable_edge {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (ρ : ℝ) :
    Measurable fun p : (M × M) × ℝ => cseg k (coo k ρ p.1.1) (coo k ρ p.1.2) p.2 := by
  have h1 : Measurable fun p : (M × M) × ℝ => coo k ρ p.1.1 :=
    measurable_coo.comp (measurable_fst.comp measurable_fst)
  have h2 : Measurable fun p : (M × M) × ℝ => coo k ρ p.1.2 :=
    measurable_coo.comp (measurable_snd.comp measurable_fst)
  exact hk.smooth_symm.continuous.measurable.comp
    (h1.add (measurable_snd.smul (h2.sub h1)))

end

end MathlibExt.KhesinClosed
