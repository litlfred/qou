/-
Two-body isovector counting (audit 2026-12-03-four-binding-questions §3, audit
2026-12-04-coulomb-same-lattice-radius-and-np-unit-literature §2).

A pair-summed one-body charge `Σ_{a<b} (t a + t b)` equals `(n − 1) · Σ_a t a`. So a two-body
isovector term is `(n − 1)` times the one-body term, and at three strands it is exactly twice
the one-body flavour cell. This proves the counting only: that the n − p strong part IS a
two-body term stays a Reading, not derived here.

Generic over any commutative ring; no numerical value.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

namespace QOU.Nuclear.TwoBodyIsovectorCount

open Finset

variable {R : Type*} [CommRing R]

/-- Sum over ordered pairs `a ≠ b` of `t a` is `(n − 1)` copies of each `t a`. -/
theorem sum_offDiag_fst {n : ℕ} (t : Fin n → R) :
    ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (fun p => p.1 ≠ p.2), t p.1
      = ((n : R) - 1) * ∑ a, t a := by
  rw [Finset.sum_filter, Fintype.sum_prod_type]
  have h : ∀ a : Fin n, (∑ b : Fin n, if a ≠ b then t a else 0) = ((n : R) - 1) * t a := by
    intro a
    have hs : (∑ b : Fin n, if a ≠ b then t a else 0)
        = (∑ b : Fin n, t a) - (∑ b : Fin n, if a = b then t a else 0) := by
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun b _ => ?_
      by_cases hab : a = b <;> simp [hab]
    rw [hs, Finset.sum_ite_eq, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    simp only [Finset.mem_univ, if_true, nsmul_eq_mul]
    ring
  rw [Finset.sum_congr rfl fun a _ => h a, ← Finset.mul_sum]

/-- **Two-body count.** `Σ_{a<b} (t a + t b) = (n − 1) · Σ_a t a`. -/
theorem sum_pairs_lt (n : ℕ) (t : Fin n → R) :
    ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (fun p => p.1 < p.2), (t p.1 + t p.2)
      = ((n : R) - 1) * ∑ a, t a := by
  rw [← sum_offDiag_fst t, Finset.sum_add_distrib]
  -- the second half, relabelled by the swap, is the sum over pairs with `p.1 > p.2`
  have hswap :
      ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (fun p => p.1 < p.2), t p.2
        = ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (fun p => p.2 < p.1), t p.1 := by
    refine Finset.sum_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_ <;> simp
  rw [hswap, ← Finset.sum_union]
  · refine Finset.sum_congr ?_ fun _ _ => rfl
    ext p
    simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => h.elim ne_of_lt ne_of_gt, fun h => lt_or_gt_of_ne h⟩
  · rw [Finset.disjoint_filter]
    intro p _ h1 h2
    exact lt_asymm h1 h2

/-- At three strands the two-body term is exactly twice the one-body term. -/
theorem sum_pairs_lt_three (t : Fin 3 → R) :
    ∑ p ∈ (univ : Finset (Fin 3 × Fin 3)).filter (fun p => p.1 < p.2), (t p.1 + t p.2)
      = 2 * ∑ a, t a := by
  rw [sum_pairs_lt]
  norm_num

end QOU.Nuclear.TwoBodyIsovectorCount
