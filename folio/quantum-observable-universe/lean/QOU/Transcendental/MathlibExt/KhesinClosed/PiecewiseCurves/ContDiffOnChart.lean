import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ExistsCountableMdiff

/-!
# Piecewise `C¹` curves as finitely many edges: `contDiffOn_chart`

One step towards `exists_crossing_disc`; see `PiecewiseCurves.lean`.

Archimedean step: T1 contDiffOn_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- In a chart, a `C¹` piece is `C¹`. -/
lemma contDiffOn_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {b : ℝ → M}
    {J : Set ℝ} (hb : ContMDiffOn 𝓘(ℝ, ℝ) I 1 b J) (hs : ∀ t ∈ J, b t ∈ k.source) :
    ContDiffOn ℝ 1 (fun t => k (b t)) J :=
  contMDiffOn_iff_contDiffOn.1 (hk.smooth.comp hb hs)

end MathlibExt.KhesinClosed
