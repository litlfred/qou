import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitSplit.LegLoopClosed

/-!
# A closed orbit as a sum of loops: `errLoop_closed`

One step towards `split_link`; see `OrbitSplit.lean`.

Archimedean step: T1 errLoop_closed
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [MetricSpace M] [ChartedSpace H M] in
lemma errLoop_closed {c : M → M → ℝ → M} (hc : ∀ x y, c x y 0 = x) {C : M → ℝ → M}
    (hC0 : ∀ x, C x 0 = x) (x' x : M) : errLoop c C x' x 1 = errLoop c C x' x 0 := by
  simp only [errLoop, jn, rev]
  norm_num [hC0, hc]

end

end MathlibExt.KhesinClosed
