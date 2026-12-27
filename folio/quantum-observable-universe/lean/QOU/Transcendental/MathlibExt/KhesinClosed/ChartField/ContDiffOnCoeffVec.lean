import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.DensityNeZero

/-!
# The field of a potential, in a chart: `contDiffOn_coeffVec`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 contDiffOn_coeffVec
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
lemma contDiffOn_coeffVec {α : OneForm I M} (hα : SmoothOne α) (x₀ : M) :
    ContDiffOn ℝ 1 (coeffVec α x₀) (extChartAt I x₀).target := by
  refine (contDiffOn_piLp 2).2 fun k => ?_
  exact (hα x₀ (ee k)).congr fun u _ => coeffVec_apply α x₀ u k

end

end MathlibExt.KhesinClosed
