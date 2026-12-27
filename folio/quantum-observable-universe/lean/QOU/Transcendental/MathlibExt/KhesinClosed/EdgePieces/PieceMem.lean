import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.PieceOne

/-!
# Pieces of a curve and their crossings: `piece_mem`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 piece_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma piece_mem {u v s : ℝ} (huv : u ≤ v) (hs : s ∈ Icc (0 : ℝ) 1) : u + s * (v - u) ∈ Icc u v :=
  ⟨by nlinarith [hs.1], by nlinarith [hs.2]⟩

end pieces

end MathlibExt.KhesinClosed
