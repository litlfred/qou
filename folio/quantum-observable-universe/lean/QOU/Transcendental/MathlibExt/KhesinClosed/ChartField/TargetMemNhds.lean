import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.CurlECoeff

/-!
# The field of a potential, in a chart: `target_mem_nhds`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 target_mem_nhds
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- The target of a chart is a neighbourhood of the image of an interior point. -/
lemma target_mem_nhds {x₀ : M} (h : extChartAt I x₀ x₀ ∈ interior (range I)) :
    (extChartAt I x₀).target ∈ 𝓝 (extChartAt I x₀ x₀) := by
  have := extChartAt_target_mem_nhdsWithin (I := I) x₀
  rwa [nhdsWithin_eq_nhds.2 (mem_interior_iff_mem_nhds.1 h)] at this

end

end MathlibExt.KhesinClosed
