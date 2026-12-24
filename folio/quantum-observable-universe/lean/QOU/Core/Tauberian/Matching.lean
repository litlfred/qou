import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod

/-!
# A matching between two finite sets

Two finite sets `A` and `B` have a set of disjoint pairs with as many pairs as the smaller set has elements
(`exists_matching`).
-/

set_option autoImplicit false

namespace Tauberian

theorem exists_matching {α β : Type*} (A : Finset α) (B : Finset β) : ∃ T : Finset (α × β),
    (∀ t ∈ T, t.1 ∈ A ∧ t.2 ∈ B) ∧ (∀ t ∈ T, ∀ t' ∈ T, t.1 = t'.1 → t = t') ∧
    (∀ t ∈ T, ∀ t' ∈ T, t.2 = t'.2 → t = t') ∧ T.card = min A.card B.card := by
  obtain ⟨A', hA, hA'⟩ := Finset.exists_subset_card_eq (min_le_left A.card B.card)
  obtain ⟨B', hB, hB'⟩ := Finset.exists_subset_card_eq (min_le_right A.card B.card)
  let e : A' ≃ B' := Finset.equivOfCardEq (hA'.trans hB'.symm)
  let g : A' ↪ α × β := ⟨fun a => (a, e a), fun a b h => Subtype.ext (congrArg Prod.fst h)⟩
  have hg : ∀ t ∈ Finset.univ.map g, ∃ a : A', g a = t := fun t ht => by simpa using ht
  refine ⟨Finset.univ.map g, fun t ht => ?_, fun t ht t' ht' h => ?_, fun t ht t' ht' h => ?_, ?_⟩
  · obtain ⟨a, rfl⟩ := hg t ht
    exact ⟨hA a.2, hB (e a).2⟩
  · obtain ⟨a, rfl⟩ := hg t ht
    obtain ⟨a', rfl⟩ := hg t' ht'
    exact congrArg g (Subtype.ext h)
  · obtain ⟨a, rfl⟩ := hg t ht
    obtain ⟨a', rfl⟩ := hg t' ht'
    exact congrArg g (e.injective (Subtype.ext h))
  · rw [Finset.card_map, Finset.card_univ, Fintype.card_coe, hA']

end Tauberian
