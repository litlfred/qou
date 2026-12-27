import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Piece

/-!
# Crossing numbers and winding numbers add up over edges: `piecewiseC1_jn`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 piecewiseC1_jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piecewiseC1_jn {e e' : ℝ → M} (h : PiecewiseC1 I e 1) (h' : PiecewiseC1 I e' 1)
    (he : e 1 = e' 0) : PiecewiseC1 I (jn e e') 1 :=
  piecewiseC1_join (τ := fun s _ => e s) (ρ := fun s _ => e' s) (x := e 0) h h' he.symm

end MathlibExt.KhesinClosed
