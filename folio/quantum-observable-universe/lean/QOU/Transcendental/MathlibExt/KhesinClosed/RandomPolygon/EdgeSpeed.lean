import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.EdgeIn

/-!
# Random polygons: `edge_speed`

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

lemma edge_speed (v : Fin K → M) (j : Fin K) (t : ℝ) :
    nrm (deriv (fun t => l j (edgeP hK l ρ v j t)) t) ≤ 2 * ρ j := by
  rw [edgeP, deriv_cseg (N.hl j).target, sub_eq_add_neg]
  refine (nrm_add_le _ _).trans ?_
  rw [nrm_neg]
  linarith [nrm_coo (k := l j) (N.ρ0 j) (v j), nrm_coo (k := l j) (N.ρ0 j) (v (wrap K hK (j + 1)))]

end Net

end

end MathlibExt.KhesinClosed
