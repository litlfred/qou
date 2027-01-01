import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.RhoZero

/-!
# Random polygons: `edge_in`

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

lemma edge_in (v : Fin K → M) (j : Fin K) : ∀ t ∈ Icc (0 : ℝ) 1,
    edgeP hK l ρ v j t ∈ chartCBall (l j) (ρ j) := fun t ht =>
  ⟨(N.hl j).symm_mem _, by
    change nrm (l j (cseg _ _ _ t)) ≤ _
    rw [chart_cseg (N.hl j).target]
    exact nrm_segment_le (nrm_coo (N.ρ0 j) _) (nrm_coo (N.ρ0 j) _) ht⟩

end Net

end

end MathlibExt.KhesinClosed
