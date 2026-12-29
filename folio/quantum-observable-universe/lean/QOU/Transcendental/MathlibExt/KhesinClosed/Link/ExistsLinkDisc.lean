import QOU.Transcendental.MathlibExt.KhesinClosed.Link.LinkUnique

/-!
# The linking number of two disjoint loops: `exists_link_disc`

One step towards `exists_link`; see `Link.lean`.

Archimedean step: T2 exists_link_disc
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

/-- A disc that spans `a` and crosses finitely many curves transversally. -/
theorem exists_link_disc {a : ℝ → M} (ha : IsLoop I a) {J : Type*} [Finite J] {b : J → ℝ → M}
    (hb : ∀ j, PiecewiseC1 I (b j) 1) (hd : ∀ j, Apart a (b j)) :
    ∃ G : ℂ → M, IsDisc I G ∧ Spans G a ∧ ∀ j, ∃ X, MCross μ G (b j) 1 X := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff ha.piecewise
  obtain ⟨G₀, h1, h2⟩ := exists_isDisc hI (continuousOn_of_piecewise ha.piecewise) ha.closed hC hCd
  obtain ⟨G, h3, h4, h5⟩ := exists_crossing_disc hI hμ h1 hb fun j s hs t ht => by
    rw [h2 s hs]; exact hd j s hs t ht
  exact ⟨G, h3, fun s hs => (h4 s).trans (h2 s hs), h5⟩

end MathlibExt.KhesinClosed
