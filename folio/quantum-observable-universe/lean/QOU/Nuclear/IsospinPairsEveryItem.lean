import QOU.Nuclear.IsospinExchangePairCount

/-!
# Exchange sums and isospin-zero pairs: every item in one theorem

`isospin_pairs_every_item` states together, for amplitudes in any commutative ring on the subsets of
`A` nucleons: the exchange sum on a state that the lowering operator annihilates, the exchange sum
at the one set on which a state is concentrated, the existence of annihilated states, and the case
of the deuteron. The sum over ordered pairs `i ≠ j` is the sum over all ordered pairs, since the
term `i = j` is zero.
-/

namespace QOU.Nuclear.IsospinExchange

open Finset

variable {R : Type*} [CommRing R]

/-- The exchange sum over ordered pairs of different nucleons. -/
theorem sum_ne_eq_pairDefect {A : ℕ} (v : Finset (Fin A) → R) (s : Finset (Fin A)) :
    ∑ i, ∑ j ∈ univ.erase i, (v s - v (s.image (Equiv.swap i j))) = pairDefect v s := by
  refine sum_congr rfl fun i _ => ?_
  rw [← add_sum_erase univ _ (mem_univ i), Equiv.swap_self, Equiv.coe_refl, image_id, sub_self,
    zero_add]

/-- **Isospin-zero pairs.** -/
theorem isospin_pairs_every_item (A : ℕ) :
    (∀ v : Finset (Fin A) → R, (∀ s, ∑ i ∈ sᶜ, v (insert i s) = 0) → ∀ s : Finset (Fin A),
      ∑ i, ∑ j ∈ univ.erase i, (v s - v (s.image (Equiv.swap i j))) =
        2 * (s.card : R) * ((A - s.card : ℕ) + 1) * v s) ∧
    (∀ (v : Finset (Fin A) → R) (s : Finset (Fin A)), v s = 1 → (∀ t, t ≠ s → v t = 0) →
      ∑ i, ∑ j ∈ univ.erase i, (v s - v (s.image (Equiv.swap i j))) =
        2 * (s.card : R) * (A - s.card : ℕ)) ∧
    (∀ z : ℕ, 2 * z ≤ A → ∃ v : Finset (Fin A) → R, (∀ s, ∑ i ∈ sᶜ, v (insert i s) = 0) ∧
      ∃ s : Finset (Fin A), s.card = z ∧ v s = 1) := by
  have hc : ∀ s : Finset (Fin A), sᶜ.card = A - s.card := fun s => by
    rw [card_compl, Fintype.card_fin]
  refine ⟨fun v hv s => ?_, fun v s h1 h0 => ?_, fun z hz => ?_⟩
  · rw [sum_ne_eq_pairDefect, pairDefect_of_lowerOp_eq_zero (funext hv) s, hc]
    ring
  · have hv : v = fun t => if t = s then (1 : R) else 0 := funext fun t => by
      split_ifs with h
      · rw [h, h1]
      · exact h0 t h
    rw [sum_ne_eq_pairDefect, hv, pairDefect_diag, hc]
    ring
  · obtain ⟨v, hv, h⟩ := exists_highestWeight (A := A) (R := R) z hz
    exact ⟨v, fun s => congrFun hv s, h⟩

end QOU.Nuclear.IsospinExchange
