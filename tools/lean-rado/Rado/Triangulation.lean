import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Homeomorph.Defs

/-!
# `MathlibExt.Rado.Triangulation` — finite triangulations of a space

Bean `qou-0nr6` (parent `qou-qhcr`), issue #16026: Radó's theorem in Lean.

A **finite 2-dimensional triangulation** of a topological space `X` is a finite set `V` of
vertices, a finite family of triangles (three-element subsets of `V`), and a homeomorphism
from the geometric realization to `X`. The realization is the union, inside the vector space
`V → ℝ`, of the convex hulls of the coordinate vectors `e_v` of each triangle's vertices. Edges
are not stored: they are the two-element subsets of the triangles.

The **Euler characteristic** `eulerChar T = #V − #E + #F` is attached to the triangulation, not
to `X`. Its independence of the triangulation is not proved here; the Riemann–Hurwitz work is
stated relative to a triangulation and does not need it.

This file is the shared interface between the Radó proof and the Riemann–Hurwitz work
(`MathlibExt/RiemannHurwitzCount.lean` and its bridge), agreed 2026-12-19.

No axiom, no `sorry`.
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

end MathlibExt.Rado
