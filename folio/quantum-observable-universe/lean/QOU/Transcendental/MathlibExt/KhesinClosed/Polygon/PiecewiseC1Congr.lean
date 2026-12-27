import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.PiecewiseC1OfPieces
import MathlibExt.CurvePieces.Grid

/-!
# Closed polygons and ladders with equal steps: `piecewiseC1_congr`

One step towards `ladder_le`; see `Polygon.lean`.

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- A piecewise `C¹` curve depends only on the times in the unit interval. -/
lemma piecewiseC1_congr {a b : ℝ → M} (h : PiecewiseC1 I a 1)
    (hab : ∀ s ∈ Icc (0 : ℝ) 1, b s = a s) : PiecewiseC1 I b 1 := by
  obtain ⟨S, hS⟩ := h
  exact ⟨S, fun s t h0 hst h1 hd => (hS s t h0 hst h1 hd).congr fun r hr =>
    hab r ⟨h0.trans hr.1, hr.2.trans h1⟩⟩

end

end MathlibExt.KhesinClosed
