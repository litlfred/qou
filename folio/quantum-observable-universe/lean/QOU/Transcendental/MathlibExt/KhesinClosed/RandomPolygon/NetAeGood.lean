import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.NetConstNeTop

/-!
# Random polygons: `Net.ae_good`

One step towards `Net.mean_dbl_edge`; see `RandomPolygon.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section random

variable [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include hI hμ hν N

omit [CompactSpace M] in
/-- Almost surely, the vertices are near the points `x j`. -/
lemma Net.ae_good : ∀ᵐ v ∂(ranV ν x δ), ∀ j, v j ∈ Metric.ball (x j) δ := by
  haveI := N.prob hI hμ hν
  refine ae_all_iff.2 fun j => ?_
  have h1 : ∀ᵐ y ∂(ν[|Metric.ball (x j) δ]), y ∈ Metric.ball (x j) δ :=
    ae_cond_mem Metric.isOpen_ball.measurableSet
  exact (measurePreserving_eval _ j).quasiMeasurePreserving.ae h1

end random

end

end MathlibExt.KhesinClosed
