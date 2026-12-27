import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.RhoZeroPrime

/-!
# Random polygons: `ne`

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

lemma ne (j : Fin K) : j ≠ wrap K hK (j + 1) := fun h => by
  have h2 := N.two
  have h1 := congrArg Fin.val h
  rcases Nat.lt_or_ge (j + 1 : ℕ) K with h3 | h3
  · rw [wrap_of_lt hK h3] at h1; simp at h1
  · rw [wrap, dif_neg (not_lt.2 h3)] at h1
    have := j.2; simp at h1; omega

end Net

end

end MathlibExt.KhesinClosed
