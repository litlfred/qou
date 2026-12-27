import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.AeOffDisc

/-!
# Pieces of a curve and their crossings: `dense_off_discs`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 dense_off_discs
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section dense

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The points off two discs. -/
def offDiscs (G G' : ℂ → M) : Set M :=
  {x | x ∉ G '' Metric.closedBall 0 1 ∧ x ∉ G' '' Metric.closedBall 0 1}

/-- **The points off two discs are dense.** -/
theorem dense_off_discs [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {G G' : ℂ → M} (hG : IsDisc I G) (hG' : IsDisc I G') : Dense (offDiscs G G') := by
  intro x
  refine mem_closure_iff_nhds.2 fun O hO => ?_
  obtain ⟨k, hk, -, hkO⟩ := exists_smoothChart (hI x) hO
  obtain ⟨m, h1, h2⟩ := ((ae_off_disc hk hG).and (ae_off_disc hk hG')).exists
  exact ⟨k.symm m, hkO (hk.symm_mem m), h1, h2⟩

end dense

end MathlibExt.KhesinClosed
