import QOU.Transcendental.MathlibExt.KhesinClosed.CellMean.CoboundaryMean

/-!
# The mean linking number with a small loop: `closedCurve_chart`

One step towards `cell_mean`; see `CellMean.lean`.

Archimedean step: T2 closedCurve_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A loop in a chart is a closed curve. -/
lemma closedCurve_chart {H : Type*} [TopologicalSpace H]
    {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M] {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {b : ℝ → M} (hb : IsLoop I b)
    (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source) : ClosedCurve 1 fun t => k (b t) := by
  have h1 := preg_of_piecewise hb.piecewise 0 1 le_rfl one_pos le_rfl
  have h2 : piece b 0 1 = b := funext fun s => by simp [piece]
  rw [h2] at h1
  exact Reg.closedCurve (h1 k hk hbk) zero_le_one (congrArg k hb.closed)

end

end MathlibExt.KhesinClosed
