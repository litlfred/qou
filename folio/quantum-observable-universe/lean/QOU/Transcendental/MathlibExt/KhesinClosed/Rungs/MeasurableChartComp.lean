import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop

/-!
# Short segments to a fixed point: `measurable_chart_comp`

One step towards `rung_misses`; see `Rungs.lean`.

Archimedean step: T2 measurable_chart_comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {Q : Type*} {m : M} {μ : ThreeForm I M}

omit [CompactSpace M] [IsManifold I ∞ M] [ChartedSpace H M] in
lemma measurable_chart_comp {k : OpenPartialHomeomorph M R3} {ρ : ℝ} {u : M → M}
    (hu : Measurable u) (hur : ∀ y, u y ∈ k.source ∧ nrm (k (u y)) ≤ ρ) :
    Measurable fun y => k (u y) := by
  have h2 : (fun x => k (u x)) = fun x => (chartCBall k ρ).indicator k (u x) := by
    funext x; exact (indicator_of_mem (show u x ∈ chartCBall k ρ from hur x) _).symm
  rw [h2]; exact (measurable_indicator_chart k ρ).comp hu

end

end MathlibExt.KhesinClosed
