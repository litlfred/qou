import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss.AeCooOff

/-!
# Random segments miss a curve: `ae_seg_miss`

One step towards `ae_edge_miss`; see `RandomMiss.lean`.

Archimedean step: T2 the cone over a curve is a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section

variable {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- Almost all segments from a point off a curve miss the curve. -/
lemma ae_seg_miss {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) {p : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p) :
    ∀ᵐ m : R3, Apart c (cseg k p m) := by
  have h1 := ae_avoid hk hc hp hp
  filter_upwards [h1] with m hm s hs t ht h
  refine hm (t / 2) s hs (Eq.trans ?_ h.symm)
  rw [bent_of_le (by linarith [ht.2]), cseg]
  congr 3; ring

end

end

end MathlibExt.KhesinClosed
