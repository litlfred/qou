import TwistedFrobeniusHopf.BlockMeasureFromFrobeniusPairing

/-!
# The block measure of a Frobenius pairing: every item in one theorem

`block_measure_every_item` states together, for a function `τ` with an expansion
`τ x = ∑ y_l χ_l x`, `χ_l 1 = d_l`, `τ 1 = 1` over a commutative ring: the block masses sum to one,
`τ` is the mean of the normalised characters, equal characters force equal values, the unit has the
largest level, and the bound under non-negative weights.
-/

namespace QOU.MassTheory.BlockMeasure.FrobeniusPairingData

open Finset

/-- **The block measure of a Frobenius pairing.** -/
theorem block_measure_every_item {R : Type*} [CommRing R] [DecidableEq R] {A : Type*} [Ring A]
    {Λ : Type*} [Fintype Λ] (D : FrobeniusPairingData R A Λ) :
    ∑ l, D.y l * D.dim l = 1 ∧
    ((∀ l, IsUnit (D.dim l : R)) → ∀ x,
      D.trM x = ∑ l, D.y l * D.dim l * (D.χ l x * Ring.inverse (D.dim l : R))) ∧
    (∀ a b, (∀ l, D.χ l a = D.χ l b) → D.trM a = D.trM b) ∧
    ((∀ l, (D.dim l : R) ≠ 0) → ∀ E : Λ → ℕ,
      (univ.filter fun l => D.χ l 1 ≠ 0).sup E = univ.sup E ∧
      ∀ x, (univ.filter fun l => D.χ l x ≠ 0).sup E ≤ (univ.filter fun l => D.χ l 1 ≠ 0).sup E) ∧
    (∀ [LinearOrder R] [IsStrictOrderedRing R], (∀ l, 0 ≤ D.y l) →
      (∀ l, 0 ≤ D.y l * D.dim l) ∧
      ∀ (x : A) (M : R), (∀ l, D.χ l x ≤ M * D.dim l) → D.trM x ≤ M) := by
  refine ⟨D.blockMass_sum_eq_one, D.trM_eq_expectation, fun a b h => ?_, fun hd E => ⟨?_, ?_⟩, ?_⟩
  · rw [D.pairing, D.pairing]
    exact sum_congr rfl fun l _ => by rw [h l]
  · convert D.level_one_eq_top hd E using 1 <;> rfl
  · intro x
    convert D.level_le_level_one hd E x using 1 <;> rfl
  · intro _ _ hy
    exact ⟨D.blockMass_nonneg hy, fun x M hM => D.trM_le_of_normalised_le hy hM⟩

end QOU.MassTheory.BlockMeasure.FrobeniusPairingData
