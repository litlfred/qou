import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Homeomorph.Defs

/-!
# Radó's triangulation interface, mirrored into QOU, and the branch-vertex hypothesis

The structure `FiniteTriangulation`, `edges`, `eulerChar`, `vertexPt` and `HasVertices` below
are copied word for word from `tools/lean-rado/Rado/Triangulation.lean`, the standalone Radó
package. That package proves (sorry-free) that every compact connected Riemann surface has a
`FiniteTriangulation` (`MathlibExt.Rado.nonempty_finiteTriangulation`), but it is built on
Lean v4.32.2 and QOU is on v4.24.0, so QOU cannot import it yet (owner card 2026-12-27:
build the Riemann–Hurwitz bridge in QOU, conditional on Radó). At the toolchain bump this file
is retired to fsh-guts and the import of `Rado.Triangulation` takes its place.

The one statement QOU does not yet have is carried by the class `BranchTriangulable X`: for
every finite set `B` of points of `X` there is a finite triangulation with `B` among its
vertices. It is a real proposition (false for any space that is not a compact surface), and
it is the Radó theorem together with stellar subdivision at the points of `B`. The standalone
package proves exactly this field, for every compact connected Riemann surface, as
`MathlibExt.Rado.exists_finiteTriangulation_hasVertices` (qou PR #20552, standard axioms only);
the instance waits only for the QOU toolchain bump to v4.32. No instance is given here.

No axiom, no `sorry`.

-- Ref: [leitner2026] beans qou-0nr6, qou-gu23 (T. Radó, Acta Sci. Math. Szeged 2 (1925)
-- 101–121, is not yet in the bibliography)
-/
namespace MathlibExt.Rado

open Set

variable {V : Type*}

/-- The coordinate vector `e_v ∈ V → ℝ` of a vertex. -/
noncomputable def vertexVec [DecidableEq V] (v : V) : V → ℝ := Pi.single v 1

/-- The closed geometric simplex spanned by a finite set of vertices. -/
noncomputable def simplex [DecidableEq V] (s : Finset V) : Set (V → ℝ) :=
  convexHull ℝ (vertexVec '' (s : Set V))

/-- The geometric realization of a family of simplices: the union of their closed simplices. -/
noncomputable def realization [DecidableEq V] (K : Finset (Finset V)) : Set (V → ℝ) :=
  ⋃ s ∈ K, simplex s

/-- A finite triangulation of `X` by triangles: a finite vertex type, a finite family of
three-element vertex sets covering every vertex, and a homeomorphism from the realization
onto `X`. -/
structure FiniteTriangulation (X : Type*) [TopologicalSpace X] where
  /-- The vertex type. -/
  V : Type
  [fintypeV : Fintype V]
  [decEqV : DecidableEq V]
  /-- The triangles. -/
  faces : Finset (Finset V)
  /-- Each triangle has three vertices. -/
  card_face : ∀ t ∈ faces, t.card = 3
  /-- Every vertex lies in some triangle. -/
  vertex_mem : ∀ v : V, ∃ t ∈ faces, v ∈ t
  /-- The realization is homeomorphic to `X`. -/
  homeo : realization faces ≃ₜ X

namespace FiniteTriangulation

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X)

attribute [instance] FiniteTriangulation.fintypeV FiniteTriangulation.decEqV

/-- The edges: two-element subsets of triangles. -/
def edges : Finset (Finset T.V) := T.faces.biUnion fun t => t.powersetCard 2

/-- The Euler characteristic `#V − #E + #F` of the triangulation. -/
def eulerChar : ℤ := (Fintype.card T.V : ℤ) - T.edges.card + T.faces.card

theorem vertexVec_mem_realization (v : T.V) : vertexVec v ∈ realization T.faces := by
  obtain ⟨t, ht, hv⟩ := T.vertex_mem v
  exact mem_biUnion ht (subset_convexHull ℝ _ ⟨v, hv, rfl⟩)

/-- The point of `X` at a vertex. -/
noncomputable def vertexPt (v : T.V) : X := T.homeo ⟨vertexVec v, T.vertexVec_mem_realization v⟩

/-- A triangulation **has a finite set `B` among its vertices** when every point of `B` is the
image of a vertex. This is the form the Riemann–Hurwitz count needs, with `B` the branch
points. -/
def HasVertices (B : Set X) : Prop := ∀ b ∈ B, ∃ v : T.V, T.vertexPt v = b

theorem edge_card (e) (he : e ∈ T.edges) : e.card = 2 := by
  obtain ⟨t, -, he⟩ := Finset.mem_biUnion.1 he
  exact (Finset.mem_powersetCard.1 he).2

end FiniteTriangulation

/-- **Radó with prescribed vertices.** Every finite set of points of `X` lies among the
vertices of some finite triangulation of `X`. For a compact connected Riemann surface this is
Radó's theorem followed by subdivision at the given points. -/
class BranchTriangulable (X : Type*) [TopologicalSpace X] : Prop where
  exists_hasVertices : ∀ B : Set X, B.Finite → ∃ T : FiniteTriangulation X, T.HasVertices B

end MathlibExt.Rado
