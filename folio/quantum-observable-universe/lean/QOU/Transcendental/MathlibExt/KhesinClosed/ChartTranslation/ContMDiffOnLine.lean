import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation.HasMFDerivAtLine

/-!
# Moving a small set by a translation in a chart: `contMDiffOn_line`

One step towards `exists_translation`; see `ChartTranslation.lean`.

Archimedean step: T2 contMDiffOn_line
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M]

/-- A line in the chart is a `C¹` path. -/
lemma contMDiffOn_line {x₀ : M} {u v : E3} {J : Set ℝ}
    (h : ∀ s ∈ J, u + s • v ∈ (extChartAt I x₀).target) :
    ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => (extChartAt I x₀).symm (u + s • v)) J := by
  have h1 : ContMDiffOn 𝓘(ℝ, E3) I 1 (extChartAt I x₀).symm (extChartAt I x₀).target :=
    (contMDiffOn_extChartAt_symm (n := ∞) x₀).of_le (one_le_two.trans two_le_infty)
  have h2 : ContDiff ℝ 1 fun s : ℝ => u + s • v := by fun_prop
  exact h1.comp h2.contMDiff.contMDiffOn h

end

end MathlibExt.KhesinClosed
