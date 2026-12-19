/-
Copyright (c) 2026 Quantum Observable Universe Contributors.
Released under CC BY 4.0 as described in the repository LICENSE.

Mathlib (after v4.24) replaced the two fields `empty_notMem` and `down_closed` of
`Geometry.SimplicialComplex` by one field `isRelLowerSet_faces : IsRelLowerSet faces
Finset.Nonempty`.  This lemma turns the two old fields into the new one, so a complex
written in the old style needs only one field changed.
-/
import Mathlib.Analysis.Convex.SimplicialComplex.Basic

namespace Geometry.SimplicialComplex

/-- The old pair of fields (no empty face, closed under non-empty subsets) gives the
new field `isRelLowerSet_faces`. -/
theorem isRelLowerSet_of_old {E : Type*} {faces : Set (Finset E)} (empty_notMem : ∅ ∉ faces)
    (down_closed : ∀ {s t : Finset E}, s ∈ faces → t ⊆ s → t ≠ ∅ → t ∈ faces) :
    IsRelLowerSet faces Finset.Nonempty := fun s hs =>
  ⟨Finset.nonempty_iff_ne_empty.2 fun h => empty_notMem (h ▸ hs),
    fun _ hts ht => down_closed hs hts ht.ne_empty⟩

/-- The old `down_closed`, with the non-emptiness hypothesis written `t ≠ ∅`. -/
theorem down_closed_ne {𝕜 E : Type*} [Ring 𝕜] [PartialOrder 𝕜] [AddCommGroup E] [Module 𝕜 E]
    (K : SimplicialComplex 𝕜 E) {s t : Finset E} (hs : s ∈ K.faces) (hts : t ⊆ s)
    (ht : t ≠ ∅) : t ∈ K.faces :=
  K.down_closed hs hts (Finset.nonempty_iff_ne_empty.2 ht)

end Geometry.SimplicialComplex
