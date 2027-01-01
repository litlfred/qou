import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.PolPiece

/-!
# Random polygons: `pol_grid`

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

lemma pol_grid (j : Fin K) : pol hK l ρ v (grid K j) = v j := by
  rw [← piece_zero (pol hK l ρ v) (grid K j) (grid K (j + 1)),
    N.pol_piece hv j 0 ⟨le_rfl, zero_le_one⟩, N.edge_zero hv]

end Net

end

end MathlibExt.KhesinClosed
