import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.PieceZero

/-!
# Pieces of a curve and their crossings: `piece_one`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 piece_one
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piece_one {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 1 = b v := by simp [piece]

end pieces

end MathlibExt.KhesinClosed
