import QOU.Transcendental.MathlibExt.KhesinClosed.RandomVertex.CooOfMem

/-!
# Random points of a chart: `nrm_coo`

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

lemma nrm_coo (h : 0 ≤ ρ) (x : M) : nrm (coo k ρ x) ≤ ρ := by
  by_cases hx : x ∈ chartCBall k ρ
  · rw [coo_of_mem hx]; exact hx.2
  · rw [coo, indicator_of_notMem hx]
    have : nrm (0 : R3) = 0 := by simp [nrm]
    rw [this]; exact h

end

end

end MathlibExt.KhesinClosed
