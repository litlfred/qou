/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Homeomorph.Defs

/-!
# Radó's triangulation interface, mirrored into QOU, and the branch-vertex hypothesis: `vertexVec_mem_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Triangulation`.

Archimedean step: T3 `vertexVec_mem_realization`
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

end FiniteTriangulation

end MathlibExt.Rado
