import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ExistsChartSign

/-!
# The sign of a chart, and small charts: `InChart.smooth`

One step towards `exists_smoothChart`; see `ChartSign.lean`.

Archimedean step: T2 a continuous function without zeros on a connected space has one sign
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

variable (I) in
/-- The chart `k` lies in the domain of the chart at `x₀`, and differs from it by a smooth map. -/
structure InChart (k : OpenPartialHomeomorph M R3) (x₀ : M) : Prop where
  mem : ∀ z, k.symm z ∈ (extChartAt I x₀).source
  smooth_top : ContDiff ℝ ∞ fun z => extChartAt I x₀ (k.symm z)
  nhds : ∀ z, (extChartAt I x₀).target ∈ 𝓝 (extChartAt I x₀ (k.symm z))

omit [IsManifold I ∞ M] in
lemma InChart.smooth {k : OpenPartialHomeomorph M R3} {x₀ : M} (h : InChart I k x₀) :
    ContDiff ℝ 2 fun z => extChartAt I x₀ (k.symm z) :=
  h.smooth_top.of_le (WithTop.coe_le_coe.2 le_top)

end

end MathlibExt.KhesinClosed
