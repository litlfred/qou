/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.FiniteTriangulationPuncturedSubsetRealizationOfSubset

/-!
# A face of a triangulation with its corners removed

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

Every point of the closed simplex on `s` has nonnegative coordinates, all zero off `s`
(`simplex_subset_coords`), so the vertex `e_v` lies in it only when `v ∈ s`
(`mem_of_vertexVec_mem_simplex`). The barycentre `bary s` is a point of the simplex with every
coordinate on `s` positive (`bary_mem`, `bary_pos`). Remove the corners (`punctured`): when `s`
has at least two vertices, what is left is star-shaped about the barycentre
(`starConvex_punctured`), because a point strictly between the barycentre and the face is
positive in two coordinates and so is no vertex.

No axiom, no `sorry`.

The earlier results, one per module, are in `Punctured/`.

Archimedean step: T3 `FiniteTriangulation.exists_face_of_mem_edges`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- Every edge lies in a triangle. -/
theorem FiniteTriangulation.exists_face_of_mem_edges {X : Type*} [TopologicalSpace X]
    (T : FiniteTriangulation X) {e : Finset T.V} (he : e ∈ T.edges) : ∃ t ∈ T.faces, e ⊆ t := by
  obtain ⟨t, ht, he⟩ := Finset.mem_biUnion.1 he
  exact ⟨t, ht, (Finset.mem_powersetCard.1 he).1⟩

end MathlibExt.Rado
