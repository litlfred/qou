import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.EdgeSmooth

/-!
# Random polygons: `edge_zero`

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
variable {v : Fin K → M} (hv : ∀ j, v j ∈ Metric.ball (x j) δ)
include hv

lemma edge_zero (j : Fin K) : edgeP hK l ρ v j 0 = v j := by
  rw [edgeP, cseg_zero, symm_coo (N.ball_l j (hv j))]

end Net

end

end MathlibExt.KhesinClosed
