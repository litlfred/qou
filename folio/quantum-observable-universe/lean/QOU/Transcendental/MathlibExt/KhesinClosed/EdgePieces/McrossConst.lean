import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.MSumPieces

/-!
# Pieces of a curve and their crossings: `mcross_const`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 mcross_const
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section pieces

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma mcross_const (μ : ThreeForm I M) {G : ℂ → M} {P : M}
    (hP : P ∉ G '' Metric.closedBall 0 1) : MCross μ G (fun _ => P) 1 ∅ :=
  ⟨fun w hw _ _ => ⟨fun h => absurd ⟨w, hw, h⟩ hP, fun h => absurd h (Finset.notMem_empty _)⟩,
    fun _ h => absurd h (Finset.notMem_empty _), fun _ h => absurd h (Finset.notMem_empty _),
    fun _ h => absurd h (Finset.notMem_empty _)⟩

end pieces

end MathlibExt.KhesinClosed
