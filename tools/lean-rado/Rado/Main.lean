/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Compact
import Rado.OpenCover
import Rado.Subdivide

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

Any finite set of points (for instance the branch values of a map) can be made vertices by
stellar subdivision (`Triangulation.exists_vertices`): `exists_triangulation_vertices` in
general, and with finitely many triangles when the surface is compact
(`exists_finite_triangulation_vertices`).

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

/-- **Radó with given vertices.** On a second-countable connected Riemann surface, any finite set
of points are vertices of some triangulation. -/
theorem exists_triangulation_vertices (X : Type) [TopologicalSpace X] [ChartedSpace ℂ X]
    [IsManifold (modelWithCornersSelf ℂ ℂ) 1 X] [SecondCountableTopology X] [ConnectedSpace X]
    [T2Space X] {P : Set X} (hP : P.Finite) :
    ∃ T : Triangulation X, P ⊆ range T.vertexPt := by
  obtain ⟨T⟩ := nonempty_triangulation X
  obtain ⟨T', hT', -⟩ := T.exists_vertices hP
  exact ⟨T', hT'⟩

/-- **Radó with given vertices, compact case.** On a compact connected Riemann surface, any
finite set of points are vertices of a triangulation with finitely many triangles. -/
theorem exists_finite_triangulation_vertices (X : Type) [TopologicalSpace X] [ChartedSpace ℂ X]
    [IsManifold (modelWithCornersSelf ℂ ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]
    [T2Space X] {P : Set X} (hP : P.Finite) :
    ∃ T : Triangulation X, T.faces.Finite ∧ P ⊆ range T.vertexPt := by
  obtain ⟨T⟩ := nonempty_finiteTriangulation X
  obtain ⟨T', hT', hfin⟩ := T.toTriangulation.exists_vertices hP
  exact ⟨T', hfin (T.faces.finite_toSet), hT'⟩

theorem Triangulation.toFinite_vertexPt {X : Type*} [TopologicalSpace X] (T : Triangulation X)
    (h : T.faces.Finite) (v : T.V) : (T.toFinite h).vertexPt v = T.vertexPt v := rfl

/-- **Radó with prescribed vertices, finite form.** On a compact connected Riemann surface, every
finite set of points lies among the vertices of some finite triangulation. This is the field of
the `BranchTriangulable` class in qou (`MathlibExt/Rado/Triangulation.lean`, PR 20427). -/
theorem exists_finiteTriangulation_hasVertices (X : Type) [TopologicalSpace X] [ChartedSpace ℂ X]
    [IsManifold (modelWithCornersSelf ℂ ℂ) 1 X] [CompactSpace X] [ConnectedSpace X]
    [T2Space X] (B : Set X) (hB : B.Finite) :
    ∃ T : FiniteTriangulation X, T.HasVertices B := by
  obtain ⟨T, hfin, hT⟩ := exists_finite_triangulation_vertices X hB
  refine ⟨T.toFinite hfin, fun b hb => ?_⟩
  obtain ⟨v, hv⟩ := hT hb
  exact ⟨v, (T.toFinite_vertexPt hfin v).trans hv⟩

end MathlibExt.Rado
