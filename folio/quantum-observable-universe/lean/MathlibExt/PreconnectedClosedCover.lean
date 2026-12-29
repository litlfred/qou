import Mathlib.Topology.Connected.Clopen

/-!
# A connected set in a finite closed cover with disjoint parts

A connected set that is covered by finitely many closed sets, no two of which meet in it, is in one
of them.
-/

set_option autoImplicit false

namespace MathlibExt

/-- Let finitely many closed sets `T i` cover the nonempty connected set `C`, and let no point of
`C` be in two of them. Then `C` is in one `T i`. -/
theorem exists_subset_of_isPreconnected {X ι : Type*} [TopologicalSpace X] [Finite ι] {C : Set X}
    (hC : IsPreconnected C) (hne : C.Nonempty) {T : ι → Set X} (hT : ∀ i, IsClosed (T i))
    (hcov : C ⊆ ⋃ i, T i) (hd : ∀ i j, i ≠ j → ∀ x ∈ C, x ∈ T i → x ∉ T j) : ∃ i, C ⊆ T i := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov hx)
  refine ⟨i, fun y hy => ?_⟩
  by_contra hyi
  have hB : IsClosed (⋃ j : {j // j ≠ i}, T j) := isClosed_iUnion_of_finite fun j => hT j
  have hs : C ⊆ T i ∪ ⋃ j : {j // j ≠ i}, T j := fun z hz => by
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (hcov hz)
    by_cases h : j = i
    · exact Or.inl (h ▸ hj)
    · exact Or.inr (Set.mem_iUnion.2 ⟨⟨j, h⟩, hj⟩)
  obtain ⟨z, hz, hzi, hzB⟩ := isPreconnected_closed_iff.1 hC _ _ (hT i) hB hs ⟨x, hx, hi⟩
    ⟨y, hy, (hs hy).resolve_left hyi⟩
  obtain ⟨⟨j, hj⟩, hzj⟩ := Set.mem_iUnion.1 hzB
  exact hd i j (Ne.symm hj) z hz hzi hzj

end MathlibExt
