import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.NetAeGood

/-!
# Random polygons: `Net.ae_edges_miss`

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

/-- **The random polygon misses a curve.** -/
theorem Net.ae_edges_miss {e : ℝ → M} (he : PiecewiseC1 I e 1) :
    ∀ᵐ v ∂(ranV ν x δ), ∀ j, Apart e (edgeP hK l ρ v j) := by
  haveI := N.prob hI hμ hν
  refine ae_all_iff.2 fun j => ?_
  exact (map_pair (m := fun j => ν[|Metric.ball (x j) δ])
    (wrap_ne hK N.two j)).quasiMeasurePreserving.ae
      (ae_edge_miss hI hμ hν (N.hl j)
    (N.const_ne_top hI hμ hν) (rand_ball x δ j _ _ (N.ball_l j)) (rand_ball x δ _ _ _ (N.ball_l' j))
        he)

end random

end

end MathlibExt.KhesinClosed
