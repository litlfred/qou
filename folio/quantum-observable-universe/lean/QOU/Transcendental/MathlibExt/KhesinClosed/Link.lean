import QOU.Transcendental.MathlibExt.KhesinClosed.Link.ExistsLinkDisc

/-!
# The linking number of two disjoint loops

`Link μ a b n`: the loops `a` and `b`, run through in unit time, are disjoint, and a disc that spans
`a` crosses `b` transversally with the signed number `n`. In a compact simply connected 3-manifold
two disjoint piecewise `C¹` loops have exactly one linking number (`exists_link`, `Link.unique`). A
disc for `a` can be chosen that crosses finitely many curves transversally (`exists_link_disc`).

Archimedean step: T2 exists_link number as an intersection number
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

/-- **Disjoint loops have a linking number.** -/
theorem exists_link {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hd : Apart a b) :
    ∃ n, Link μ a b n := by
  obtain ⟨G, h1, h2, h3⟩ := exists_link_disc (J := Unit) hI hμ ha (fun _ => hb.piecewise)
    fun _ => hd
  obtain ⟨X, hX⟩ := h3 ()
  exact ⟨_, hd, G, X, h1, h2, hX, rfl⟩

end MathlibExt.KhesinClosed
