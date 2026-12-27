import QOU.Transcendental.MathlibExt.KhesinClosed.Link.SpansApart

/-!
# The linking number of two disjoint loops: `Link.unique`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 Link.unique
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
include hI hμ

/-- **The linking number is unique.** -/
theorem Link.unique {a b : ℝ → M} (hb : IsLoop I b) {n n' : ℤ} (h : Link μ a b n)
    (h' : Link μ a b n') : n = n' := by
  obtain ⟨-, G, X, hG, hs, hX, rfl⟩ := h
  obtain ⟨-, G', X', hG', hs', hX', rfl⟩ := h'
  exact mSum_eq hI hμ hG hG' (hs.eq hs') (continuousOn_of_piecewise hb.piecewise) hb.closed
    (preg_of_piecewise hb.piecewise) hX hX'

end MathlibExt.KhesinClosed
