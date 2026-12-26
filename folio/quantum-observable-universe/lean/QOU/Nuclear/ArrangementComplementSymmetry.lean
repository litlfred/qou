import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Lattice.Fold

/-!
# Charge symmetry of arrangement readouts by complementation

A strong-part readout counts cells by how many protons they hold. When every cell predicate is
unchanged by swapping protons and neutrons, the readout `f` of an arrangement (the proton set
`S` among `A` sites) satisfies `f Sᶜ = f S`. Complementation is then a bijection between the
`z`-subsets and the `(A − z)`-subsets, so two readouts built from `f` are mirror symmetric:

* the trace readout, the sum of `f` over all charge-`z` arrangements;
* the ground-state readout, the maximum of `f` over them.
-/

namespace QOU.Nuclear.ArrangementComplement

open Finset

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- Complementation maps `z`-subsets onto `(card α − z)`-subsets. -/
theorem compl_mem_powersetCard {z : ℕ} {S : Finset α}
    (hS : S ∈ powersetCard z (univ : Finset α)) :
    Sᶜ ∈ powersetCard (Fintype.card α - z) (univ : Finset α) := by
  rw [mem_powersetCard] at hS ⊢
  exact ⟨subset_univ _, by rw [card_compl, hS.2]⟩

/-- Trace readout: the sum over charge-`z` arrangements equals the sum over charge-`(A − z)`
arrangements, for any complement-invariant readout. -/
theorem sum_powersetCard_compl_symm {M : Type*} [AddCommMonoid M] (f : Finset α → M)
    (hf : ∀ S, f Sᶜ = f S) {z : ℕ} (hz : z ≤ Fintype.card α) :
    ∑ S ∈ powersetCard z (univ : Finset α), f S =
      ∑ S ∈ powersetCard (Fintype.card α - z) (univ : Finset α), f S := by
  refine Finset.sum_nbij' (fun S => Sᶜ) (fun S => Sᶜ) ?_ ?_ ?_ ?_ ?_
  · intro S hS; exact compl_mem_powersetCard hS
  · intro S hS
    have h := compl_mem_powersetCard (z := Fintype.card α - z) hS
    rwa [Nat.sub_sub_self hz] at h
  · intro S _; simp
  · intro S _; simp
  · intro S _; exact (hf S).symm

omit [DecidableEq α] in
/-- The number of arrangements is mirror symmetric, so the normalised trace is too. -/
theorem card_powersetCard_compl_symm {z : ℕ} (hz : z ≤ Fintype.card α) :
    (powersetCard z (univ : Finset α)).card =
      (powersetCard (Fintype.card α - z) (univ : Finset α)).card := by
  simp only [card_powersetCard, card_univ]
  exact (Nat.choose_symm hz).symm

/-- Ground-state readout: the largest readout over charge-`z` arrangements equals the largest
over charge-`(A − z)` arrangements. -/
theorem sup'_powersetCard_compl_symm {β : Type*} [LinearOrder β] (f : Finset α → β)
    (hf : ∀ S, f Sᶜ = f S) {z : ℕ} (hz : z ≤ Fintype.card α)
    (h1 : (powersetCard z (univ : Finset α)).Nonempty)
    (h2 : (powersetCard (Fintype.card α - z) (univ : Finset α)).Nonempty) :
    (powersetCard z (univ : Finset α)).sup' h1 f =
      (powersetCard (Fintype.card α - z) (univ : Finset α)).sup' h2 f := by
  apply le_antisymm
  · refine Finset.sup'_le _ _ (fun S hS => ?_)
    rw [← hf S]
    exact Finset.le_sup' f (compl_mem_powersetCard hS)
  · refine Finset.sup'_le _ _ (fun S hS => ?_)
    rw [← hf S]
    have h := compl_mem_powersetCard (z := Fintype.card α - z) hS
    rw [Nat.sub_sub_self hz] at h
    exact Finset.le_sup' f h

end QOU.Nuclear.ArrangementComplement
