import QOU.Nuclear.WignerRangeFromPairStrength

/-!
# The range of the Wigner term: every item in one theorem

`wigner_range_every_item` states together the four parts of the page.
-/

namespace QOU.Nuclear.WignerRangeFromPairStrength

open Finset

/-- **The range of the Wigner term.** -/
theorem wigner_range_every_item :
    (∀ {R : Type*} [CommRing R] (v : ℕ → R),
      (∀ z n, pairEnergy v z n = ∑ i ∈ range (min z n), 4 * v i) ∧
      (∀ z n, z < n → pairEnergy v (z + 1) n - pairEnergy v z (n + 1) = 4 * v z) ∧
      ((∀ x : R, 4 * x = 0 → x = 0) →
        (∀ m r : ℕ,
          (∀ z, z ≤ m - r → pairEnergy v z (2 * m - z) = pairEnergy v 0 (2 * m)) ↔
            ∀ i, i < m - r → v i = 0) ∧
        ∀ r : ℕ, (∀ m z, z ≤ m - r → pairEnergy v z (2 * m - z) = pairEnergy v 0 (2 * m)) →
          ∀ i, v i = 0)) ∧
    (∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (v : ℕ → S), Antitone v →
      ∀ z z' n n' : ℕ, z ≤ z' → z < n → z' < n' →
        pairEnergy v (z' + 1) n' - pairEnergy v z' (n' + 1) ≤
          pairEnergy v (z + 1) n - pairEnergy v z (n + 1)) :=
  ⟨fun v => ⟨fun _ _ => rfl, fun z n h => by rw [pairEnergy_step v h]; ring, fun h4 =>
      ⟨localized_iff_deep_strength_zero h4 v, fixed_strength_not_localized h4 v⟩⟩,
    fun _ hv _ _ _ _ hz hn hn' => antitone_step hv hz hn hn'⟩

end QOU.Nuclear.WignerRangeFromPairStrength
