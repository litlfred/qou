/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# The alternating sum over the faces of a prism

The prism `Δⁿ × [0, 1]` is a union of `n + 1` simplices. Let `y a j` be the value of the `a`-th face of
the `j`-th simplex in a module, and `x i j` the value of the `j`-th simplex of the prism over the `i`-th
face of `Δⁿ`. The alternating sum of all `y a j` is the top minus the bottom minus the alternating sum of
the `x i j` (`prism_sum`).

**Why.** The faces `y (j + 1) j` and `y (j + 1) (j + 1)` between two neighbours cancel, so the terms with
`a = j` and `a = j + 1` telescope to `y 0 0 - y (n + 1) n`. Every other face lies on the prism over a face
of `Δⁿ`, and has there the opposite sign, because one of the two indices drops by one.
-/

set_option autoImplicit false

namespace MathlibExt.PrismSum

open Finset

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

theorem neg_one_pow_succ_smul (k : ℕ) (v : V) : (-1 : R) ^ (k + 1) • v = -((-1 : R) ^ k • v) := by
  rw [pow_succ, mul_neg_one, neg_smul]

/-- **The boundary of a prism.** -/
theorem prism_sum {n : ℕ} {y : Fin (n + 2) → Fin (n + 1) → V} {x : Fin (n + 1) → Fin n → V}
    (hs : ∀ j : Fin n, y j.succ.castSucc j.succ = y j.succ.castSucc j.castSucc)
    (hlt : ∀ (i : Fin (n + 1)) (j : Fin n), (i : ℕ) ≤ j → y i.castSucc j.succ = x i j)
    (hgt : ∀ (i : Fin (n + 1)) (j : Fin n), (j : ℕ) < i → y i.succ j.castSucc = x i j) :
    ∑ j : Fin (n + 1), ∑ a : Fin (n + 2), (-1 : R) ^ ((a : ℕ) + j) • y a j +
      ∑ j : Fin n, ∑ i : Fin (n + 1), (-1 : R) ^ ((i : ℕ) + j) • x i j =
        y 0 0 - y (Fin.last _) (Fin.last _) := by
  -- the part with `a ≤ j`
  have h1 : ∀ j : Fin (n + 1), ∑ a : Fin (n + 2), (-1 : R) ^ ((a : ℕ) + j) • y a j =
      (∑ a : Fin (n + 1), if (a : ℕ) < j then (-1 : R) ^ ((a : ℕ) + j) • y a.castSucc j else 0) +
        (y j.castSucc j - y j.succ j) +
        ∑ a : Fin (n + 1), if (j : ℕ) < a then (-1 : R) ^ ((a : ℕ) + 1 + j) • y a.succ j else 0 := by
    intro j
    have e : Even ((j : ℕ) + j) := ⟨j, rfl⟩
    have h2 : ∀ a : Fin (n + 2), (-1 : R) ^ ((a : ℕ) + j) • y a j =
        (if (a : ℕ) < j then (-1 : R) ^ ((a : ℕ) + j) • y a j else 0) +
          ((if j.castSucc = a then y a j else 0) + (if j.succ = a then - y a j else 0)) +
          (if (j : ℕ) + 1 < a then (-1 : R) ^ ((a : ℕ) + j) • y a j else 0) := by
      intro a
      have h3 : j.castSucc = a ↔ (a : ℕ) = j := by rw [Fin.ext_iff]; simp [eq_comm]
      have h4 : j.succ = a ↔ (a : ℕ) = j + 1 := by rw [Fin.ext_iff]; simp [eq_comm]
      simp only [h3, h4]
      rcases lt_trichotomy (a : ℕ) j with h | h | h
      · rw [if_pos h, if_neg h.ne, if_neg (by omega), if_neg (by omega)]; simp
      · rw [if_neg (by omega), if_pos h, if_neg (by omega), if_neg (by omega), h, e.neg_one_pow]; simp
      · rcases eq_or_ne (a : ℕ) (j + 1) with h' | h'
        · rw [if_neg (by omega), if_neg (by omega), if_pos h', if_neg (by omega), h',
            show (j : ℕ) + 1 + j = j + j + 1 by ring, neg_one_pow_succ_smul, e.neg_one_pow]; simp
        · rw [if_neg (by omega), if_neg (by omega), if_neg h', if_pos (by omega)]; simp
    have hl : ¬ ((Fin.last (n + 1) : ℕ) < j) := by simp only [Fin.val_last]; omega
    rw [sum_congr rfl fun a _ => h2 a, sum_add_distrib, sum_add_distrib, sum_add_distrib, sum_ite_eq,
      sum_ite_eq, Fin.sum_univ_castSucc, if_neg hl, add_zero, Fin.sum_univ_succ (n := n + 1)
        (fun a => if (j : ℕ) + 1 < a then (-1 : R) ^ ((a : ℕ) + j) • y a j else 0)]
    simp [sub_eq_add_neg]
  have hd : ∑ j : Fin (n + 1), (y j.castSucc j - y j.succ j) = y 0 0 - y (Fin.last _) (Fin.last _) := by
    rw [sum_sub_distrib, Fin.sum_univ_succ, Fin.sum_univ_castSucc (n := n) (fun j => y j.succ j)]
    have : ∑ j : Fin n, y j.succ.castSucc j.succ = ∑ j : Fin n, y j.castSucc.succ j.castSucc :=
      sum_congr rfl fun j _ => hs j
    rw [this]
    simp only [Fin.castSucc_zero, Fin.succ_last]
    abel
  have ha : ∑ j : Fin (n + 1), ∑ a : Fin (n + 1),
      (if (a : ℕ) < j then (-1 : R) ^ ((a : ℕ) + j) • y a.castSucc j else 0) =
        -∑ j : Fin n, ∑ i : Fin (n + 1), if (i : ℕ) ≤ j then (-1 : R) ^ ((i : ℕ) + j) • x i j else 0 := by
    rw [Fin.sum_univ_succ, ← sum_neg_distrib]
    simp only [Fin.val_zero, Nat.not_lt_zero, if_false, sum_const_zero, zero_add, Fin.val_succ,
      Nat.lt_succ_iff, ← sum_neg_distrib]
    refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
    split_ifs with h
    · rw [hlt i j h, ← add_assoc, neg_one_pow_succ_smul]
    · simp
  have hb : ∑ j : Fin (n + 1), ∑ a : Fin (n + 1),
      (if (j : ℕ) < a then (-1 : R) ^ ((a : ℕ) + 1 + j) • y a.succ j else 0) =
        -∑ j : Fin n, ∑ i : Fin (n + 1), if (j : ℕ) < i then (-1 : R) ^ ((i : ℕ) + j) • x i j else 0 := by
    have hl : ∀ a : Fin (n + 1), ¬ ((Fin.last n : ℕ) < a) := fun a => by
      simp only [Fin.val_last]; omega
    rw [Fin.sum_univ_castSucc, ← sum_neg_distrib]
    simp only [hl, if_false, sum_const_zero, add_zero, Fin.coe_castSucc, ← sum_neg_distrib]
    refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
    split_ifs with h
    · rw [hgt i j h, show (i : ℕ) + 1 + j = i + j + 1 by ring, neg_one_pow_succ_smul]
    · simp
  have hx : ∑ j : Fin n, ∑ i : Fin (n + 1), (-1 : R) ^ ((i : ℕ) + j) • x i j =
      (∑ j : Fin n, ∑ i : Fin (n + 1), if (i : ℕ) ≤ j then (-1 : R) ^ ((i : ℕ) + j) • x i j else 0) +
      ∑ j : Fin n, ∑ i : Fin (n + 1), if (j : ℕ) < i then (-1 : R) ^ ((i : ℕ) + j) • x i j else 0 := by
    simp only [← sum_add_distrib]
    refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
    split_ifs <;> first | omega | simp
  rw [sum_congr rfl fun j _ => h1 j, sum_add_distrib, sum_add_distrib, ha, hb, hd, hx]
  abel

end MathlibExt.PrismSum
