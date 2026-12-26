/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Compact
import Rado.OpenCover

/-!
# Radó's theorem for Riemann surfaces

Bean `qou-0nr6`, issue #16026.

**Theorem.** Every second-countable connected Riemann surface has a triangulation: a family of
triangles over a vertex set, each vertex in finitely many triangles, whose realization is
homeomorphic to the surface. A compact one has a finite triangulation
(`nonempty_finiteTriangulation`).

In the non-compact case, choose a locally finite good cover by chart discs (`exists_lfCover`),
cut it into cells along the circles (`Segs.exists_cellStructure`), and cone each cell off to
triangles (`CellStructure.toTriangulation`).

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set

/-- **Radó's theorem.** Every second-countable connected Riemann surface has a triangulation. -/
theorem nonempty_triangulation (X : Type) [TopologicalSpace X] [ChartedSpace ℂ X]
    [IsManifold (modelWithCornersSelf ℂ ℂ) 1 X] [SecondCountableTopology X] [ConnectedSpace X]
    [T2Space X] : Nonempty (Triangulation X) := by
  by_cases hc : CompactSpace X
  · obtain ⟨T⟩ := nonempty_finiteTriangulation X
    exact ⟨T.toTriangulation⟩
  · haveI : NoncompactSpace X := not_compactSpace_iff.1 hc
    obtain ⟨ι, d, hcov, hlf, hfin, hnot⟩ := exists_lfCover (X := X)
    have hgood : Segs.Good d :=
      ⟨hfin, fun i => (hlf.finite_nonempty_inter_compact (d i).isCompact_E).subset
        fun j ⟨y, hy1, hy2⟩ => ⟨y, (d j).γ_subset_E hy1, hy2⟩⟩
    obtain ⟨C, -⟩ := Segs.exists_cellStructure d hgood hlf hnot hcov
    exact ⟨C.toTriangulation⟩

end MathlibExt.Rado
