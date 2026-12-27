import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite sets as images and unions, without decidable equality

The operations `Finset.image`, `Finset.biUnion` and `∪` need decidable equality of the elements. The statements here say only
that a finite set with the given elements exists, and need no decidable equality.
-/

set_option autoImplicit false

namespace MathlibExt.DGBimodule

variable {α β : Type*}

theorem exists_finset_image (f : α → β) (s : Finset α) : ∃ t : Finset β, (t : Set β) = f '' s :=
  (s.finite_toSet.image f).exists_finset_coe

theorem exists_finset_union (s t : Finset α) : ∃ u : Finset α, (u : Set α) = (s : Set α) ∪ t :=
  (s.finite_toSet.union t.finite_toSet).exists_finset_coe

/-- The values `g x i` for `x` in `s` and `i` in `σ x`. -/
theorem exists_finset_image₂ {ι : Type*} (s : Finset α) (σ : α → Finset ι) (g : α → ι → β) :
    ∃ t : Finset β, ∀ y, y ∈ t ↔ ∃ x ∈ s, ∃ i ∈ σ x, g x i = y := by
  obtain ⟨t, ht⟩ := (s.finite_toSet.biUnion fun x _ => (σ x).finite_toSet.image (g x)).exists_finset_coe
  refine ⟨t, fun y => ?_⟩
  rw [← Finset.mem_coe, ht]
  simp only [Set.mem_iUnion, Set.mem_image, Finset.mem_coe, exists_prop]

theorem exists_finset_superset (s t : Finset α) : ∃ u : Finset α, s ⊆ u ∧ t ⊆ u := by
  obtain ⟨u, hu⟩ := exists_finset_union s t
  refine ⟨u, fun x hx => ?_, fun x hx => ?_⟩
  · exact Finset.mem_coe.1 (hu.symm ▸ Set.mem_union_left _ hx)
  · exact Finset.mem_coe.1 (hu.symm ▸ Set.mem_union_right _ hx)

/-- A finite subset of an image is the image of a finite subset. -/
theorem exists_finset_preimage {f : α → β} {s : Set α} {t : Finset β} (h : (t : Set β) ⊆ f '' s) :
    ∃ u : Finset α, (u : Set α) ⊆ s ∧ f '' u = t := by
  choose g h1 h2 using fun y : t => h y.2
  obtain ⟨u, hu⟩ := (Set.finite_range g).exists_finset_coe
  refine ⟨u, ?_, ?_⟩
  · rw [hu]; rintro _ ⟨y, rfl⟩; exact h1 y
  · rw [hu, ← Set.range_comp]
    ext y
    exact ⟨by rintro ⟨z, rfl⟩; exact (congrArg (· ∈ (t : Set β)) (h2 z)).mpr z.2, fun hy => ⟨⟨y, hy⟩, h2 _⟩⟩

end MathlibExt.DGBimodule
