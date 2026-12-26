import QOU.Transcendental.MathlibExt.ConeCovering.DeckLabel

/-!
# ConeCovering: `exists_isOpen`

* `exists_isOpen`

Archimedean step: T3 `exists_isOpen`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

namespace coneCover

theorem exists_isOpen (p : coneCover a h) : ∃ U : Set (coneCover a h), IsOpen U ∧ p ∈ U ∧
    ∀ s : Q, s ≠ 1 → ∀ q ∈ U, act (deck a h s) q ∉ U := by
  obtain ⟨U, hU, hp, H⟩ := exists_isOpen_disjoint (label a h p)
  refine ⟨label a h ⁻¹' U, hU.preimage (label a h).hom.continuous, hp, fun s hs q hq hq' => ?_⟩
  refine H (· * s⁻¹) (fun d e => hs (inv_eq_one.mp (mul_eq_left.mp e))) _ hq ?_
  exact (deck_label a h s q) ▸ hq'

end coneCover

end TopCat
