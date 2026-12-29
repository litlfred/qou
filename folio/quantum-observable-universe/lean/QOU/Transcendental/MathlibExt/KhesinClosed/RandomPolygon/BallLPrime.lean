import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.BallL

/-!
# Random polygons: `ball_l'`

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

namespace Net

variable {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include N

lemma ball_l' (j : Fin K) : Metric.ball (x (wrap K hK (j + 1))) δ ⊆ chartCBall (l j) (ρ j) :=
  (Metric.ball_subset_ball' (by linarith [N.adj j, N.le])).trans (N.lb j)

end Net

end

end MathlibExt.KhesinClosed
