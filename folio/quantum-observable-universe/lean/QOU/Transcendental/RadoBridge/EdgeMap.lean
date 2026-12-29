import QOU.Transcendental.MathlibExt.Rado.Punctured

/-!
# An edge minus its endpoints misses the marked vertices

Bean `qou-gu23`, step 4 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

`edgeMap` sends an edge of a triangulation `T` of `X`, minus its two endpoints, into `X`: the
edge is a two-element subset of some triangle (`T.edges`), so its open segment lies in the
realization (`punctured_subset_realization_of_subset`). If every point of `B` is a vertex of
`T`, no point of the open edge lands in `B` (`edgeMap_not_mem`); the argument is that of
`faceMap_not_mem`, with the edge in place of the face.

Archimedean step: T3 MathlibExt.Rado.FiniteTriangulation.edgeMap_not_mem

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado.FiniteTriangulation

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X)

/-- The image of an edge minus its endpoints in `X`. -/
noncomputable def edgeMap {e : Finset T.V} (he : e ∈ T.edges) : C(punctured e, X) :=
  ⟨fun x => T.homeo ⟨x.1, T.punctured_subset_realization_of_subset
      (T.exists_face_of_mem_edges he).choose_spec.1
      (T.exists_face_of_mem_edges he).choose_spec.2 x.2⟩,
    T.homeo.continuous.comp (continuous_subtype_val.subtype_mk _)⟩

/-- **An edge minus its endpoints misses the marked vertices.** -/
theorem edgeMap_not_mem {B : Set X} (hB : T.HasVertices B) {e : Finset T.V} (he : e ∈ T.edges)
    (x : punctured e) : T.edgeMap he x ∉ B := by
  intro hx
  obtain ⟨v, hv⟩ := hB _ hx
  have h := T.homeo.injective (hv.trans rfl : T.homeo _ = T.homeo _)
  have hxv : x.1 = vertexVec v := (congrArg Subtype.val h).symm
  have hve : v ∈ e := mem_of_vertexVec_mem_simplex (hxv ▸ x.2.1)
  exact x.2.2 ⟨v, hve, hxv.symm⟩

end MathlibExt.Rado.FiniteTriangulation
