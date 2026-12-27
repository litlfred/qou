import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ExistsInChart

/-!
# The sign of a chart, and small charts

The density of a volume form in a chart onto `ℝ³` is continuous and has no zeros, so it has one
sign (`exists_chart_sign`). Every neighbourhood of an interior point contains the domain of such a
chart around the point (`exists_smoothChart`).

Archimedean step: T2 exists_smoothChart continuous function without zeros on a connected space has
one sign
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable [IsManifold I ∞ M]

/-- **Small charts onto `ℝ³` around an interior point.** -/
theorem exists_smoothChart {x₀ : M} (hx : extChartAt I x₀ x₀ ∈ interior (range I)) {O : Set M}
    (hO : O ∈ 𝓝 x₀) :
    ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧ x₀ ∈ k.source ∧ k.source ⊆ O := by
  obtain ⟨k, h1, h2, h3, -⟩ := exists_inChart hx hO
  exact ⟨k, h1, h2, h3⟩

end

end MathlibExt.KhesinClosed
