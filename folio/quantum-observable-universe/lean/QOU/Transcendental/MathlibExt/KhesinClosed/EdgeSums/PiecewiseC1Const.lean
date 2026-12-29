import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Jn

/-!
# Crossing numbers and winding numbers add up over edges: `piecewiseC1_const`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 piecewiseC1_const
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piecewiseC1_const (P : M) : PiecewiseC1 I (fun _ : ℝ => P) 1 :=
  ⟨∅, fun _ _ _ _ _ _ => contMDiffOn_const⟩

end MathlibExt.KhesinClosed
