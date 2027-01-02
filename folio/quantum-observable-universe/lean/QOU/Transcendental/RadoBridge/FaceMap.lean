import QOU.Transcendental.MathlibExt.Rado.Punctured

/-!
# A face minus its corners misses the marked vertices

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

`faceMap` sends a face of a triangulation `T` of `X`, minus its corners, into `X`. If every
point of `B` is a vertex of `T` (`HasVertices B`), no point of it lands in `B`
(`faceMap_not_mem`): a point of `B` is the image of a vertex `e_v`, the homeomorphism is
injective, and `e_v` lies in the face only for `v` one of its corners.

Archimedean step: T3 MathlibExt.Rado.FiniteTriangulation.faceMap_not_mem

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado.FiniteTriangulation

variable {X : Type*} [TopologicalSpace X] (T : FiniteTriangulation X)

/-- The image of a face minus its corners in `X`. -/
noncomputable def faceMap {t : Finset T.V} (ht : t ∈ T.faces) : C(punctured t, X) :=
  ⟨fun x => T.homeo ⟨x.1, T.punctured_subset_realization ht x.2⟩,
    T.homeo.continuous.comp (continuous_subtype_val.subtype_mk _)⟩

/-- **A face minus its corners misses the marked vertices.** -/
theorem faceMap_not_mem {B : Set X} (hB : T.HasVertices B) {t : Finset T.V} (ht : t ∈ T.faces)
    (x : punctured t) : T.faceMap ht x ∉ B := by
  intro hx
  obtain ⟨v, hv⟩ := hB _ hx
  have h := T.homeo.injective (hv.trans rfl : T.homeo _ = T.homeo _)
  have hxv : x.1 = vertexVec v := (congrArg Subtype.val h).symm
  have hvt : v ∈ t := mem_of_vertexVec_mem_simplex (hxv ▸ x.2.1)
  exact x.2.2 ⟨v, hvt, hxv.symm⟩

end MathlibExt.Rado.FiniteTriangulation
