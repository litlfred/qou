import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.PolGrid

/-!
# Random polygons: `pol_apart`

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

omit N in
lemma pol_apart (N : Net I hK d δ ε x l κ ρ ρ') {e : ℝ → M}
    (h : ∀ j, Apart e (edgeP hK l ρ v j)) : Apart e (pol hK l ρ v) := fun s hs =>
  forall_of_pieces hK (p := fun z => e s ≠ z) fun j hj t ht => by
    rw [N.pol_piece hv ⟨j, hj⟩ t ht]; exact h ⟨j, hj⟩ s hs t ht

end Net

end

end MathlibExt.KhesinClosed
