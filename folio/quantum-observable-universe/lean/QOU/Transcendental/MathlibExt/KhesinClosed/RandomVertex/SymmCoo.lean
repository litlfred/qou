import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.NrmCoo

/-!
# Random points of a chart: `symm_coo`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {ρ : ℝ}

lemma symm_coo {x : M} (h : x ∈ chartCBall k ρ) : k.symm (coo k ρ x) = x := by
  rw [coo_of_mem h, k.left_inv h.1]

end

end

end MathlibExt.KhesinClosed
