import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.DenseOffDiscs

/-!
# Pieces of a curve and their crossings: `piece_zero`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 piece_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The piece of `b` between the times `u` and `v`, run through in unit time. -/
def piece {Y : Type*} (b : ℝ → Y) (u v s : ℝ) : Y := b (u + s * (v - u))

lemma piece_zero {Y : Type*} (b : ℝ → Y) (u v : ℝ) : piece b u v 0 = b u := by simp [piece]

end pieces

end MathlibExt.KhesinClosed
