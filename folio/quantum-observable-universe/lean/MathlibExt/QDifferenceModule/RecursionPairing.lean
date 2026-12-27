/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# A recursion and the pairing of the self-duality

The values of a solution of a linear recursion, with the initial values `(1 - t)⁻¹, 0, …, 0`, form
the inverse of the matrix of the pairing between the `q`-hypergeometric equation and its dual.
-/

open Finset

namespace MathlibExt.QDifference

/-- The recursion inverts the pairing: `Σ_k v_{k+i} P_{kl} = δ_{il}`. -/
theorem recursion_mul_pairing {R : Type*} [CommRing R] {n : ℕ} (A B v : ℕ → R) (q t : R)
    {i l : ℕ} (hi : i ≤ n) (hl : l ≤ n) (hA0 : A 0 = 1) (hB0 : B 0 = 1)
    (hA : ∀ k, n + 1 < k → A k = 0) (hB : ∀ k, n + 1 < k → B k = 0)
    (h0 : v 0 * (1 - q ^ i * t) = 1) (hv : ∀ m, 1 ≤ m → m ≤ n → v m = 0)
    (hr : ∀ d, d ≤ i → ∑ s ∈ range (n + 2), (B s - q ^ (i - d) * t * A s) * v (d + s) = 0) :
    ∑ k ∈ range (n + 1), v (k + i) * (if k = 0 then if l = 0 then 1 - t else 0 else
      if l = 0 then 0 else -(B (k + l) - t * (q ^ l * A (k + l)))) = if i = l then 1 else 0 := by
  rw [sum_range_succ']
  simp only [if_neg (Nat.succ_ne_zero _), if_true]
  rcases Nat.eq_zero_or_pos l with rfl | hl0
  · simp only [if_true, mul_zero, sum_const_zero, zero_add]
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · simpa using h0
    · rw [hv i hi0 hi, zero_mul, if_neg hi0.ne']
  · simp only [if_neg hl0.ne', mul_zero, add_zero]
    by_cases hli : l ≤ i
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' hli
      have h1 := hr d (by omega)
      rw [show d + l - d = l by omega, show n + 2 = (l + 1) + (n + 1 - l) by omega,
        sum_range_add, sum_range_succ'] at h1
      have h2 : ∑ k ∈ range l, (B (k + 1) - q ^ l * t * A (k + 1)) * v (d + (k + 1)) = 0 :=
        sum_eq_zero fun k hk => by
          rw [hv _ (by omega) (by have := mem_range.1 hk; omega), mul_zero]
      have h3 : (B 0 - q ^ l * t * A 0) * v (d + 0) = if d + l = l then 1 else 0 := by
        rcases Nat.eq_zero_or_pos d with rfl | hd
        · rw [zero_add] at h0
          rw [hA0, hB0, if_pos (by omega)]; linear_combination h0
        · rw [add_zero, hv d hd (by omega), mul_zero, if_neg (by omega)]
      rw [h2, h3, zero_add] at h1
      have h4 : ∑ k ∈ range n, v (k + 1 + (d + l)) * -(B (k + 1 + l) - t * (q ^ l * A (k + 1 + l)))
          = - ∑ k ∈ range (n + 1 - l), (B (l + 1 + k) - q ^ l * t * A (l + 1 + k))
            * v (d + (l + 1 + k)) := by
        rw [show n = (n + 1 - l) + (l - 1) by omega, sum_range_add, ← sum_neg_distrib]
        rw [sum_eq_zero (s := range (l - 1)) fun k _ => by
          rw [hA _ (by omega), hB _ (by omega)]; ring, add_zero]
        rw [show n + 1 - l + (l - 1) + 1 - l = n + 1 - l by omega]
        refine sum_congr rfl fun k _ => ?_
        rw [show k + 1 + l = l + 1 + k by omega, show k + 1 + (d + l) = d + (l + 1 + k) by omega]
        ring
      rw [h4]
      linear_combination -h1
    · rw [if_neg (by omega)]
      refine sum_eq_zero fun k _ => ?_
      by_cases hk : k + 1 + i ≤ n
      · rw [hv _ (by omega) hk, zero_mul]
      · rw [hA _ (by omega), hB _ (by omega)]; ring

end MathlibExt.QDifference
