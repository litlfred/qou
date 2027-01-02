/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Which line sees every pair of letters alike

The letters `i` have charges `x i` on a line, and a pair of letters has the weight `x i * x j`.

* `no_line_sees_all_pairs_alike`: if the charges add up to `0` and there are at least three letters, equal weights on all pairs of
  different letters force every charge to be `0`.
* `pairs_of_a_line`: the weights of all ordered pairs add up to minus the sum of the squares, if the charges add up to `0`.
* `all_pairs_alike_iff`: two strands of degrees `d`, `e` with the exponents `v`, `w`, where `d * v = -1` and `e * w = -1`, and a line with the
  exponent `t` and the charges `e` and `-d`. All pairs of different letters have one exponent exactly when `d * e * (d + e) * t = 1`.
* `weight_of_all_pairs`: that exponent `a` has `(d + e) * a = -1`.
* `all_pairs_two_three`: degrees `2` and `3`, with the exponent `-1 / 5`.
-/

open Finset

namespace QOU.Electromagnetism.PairsOfLetters

section Line

variable {R ι : Type*} [CommRing R] [Fintype ι]

/-- **No neutral line sees all pairs of letters alike.** The common weight `c` may be `0`. -/
theorem no_line_sees_all_pairs_alike [IsDomain R] [DecidableEq ι] (x : ι → R) (c : R) (hN : 2 < Fintype.card ι)
    (hR : (Fintype.card ι : R) ≠ 0) (h0 : ∑ i, x i = 0) (h : ∀ i j, i ≠ j → x i * x j = c) : ∀ i, x i = 0 := by
  by_cases hc : c = 0
  · intro k
    by_contra hk
    have h1 : ∀ i, i ≠ k → x i = 0 := fun i hi =>
      (mul_eq_zero.1 ((h i k hi).trans hc)).resolve_right hk
    exact hk (by rw [← h0]; exact (sum_eq_single k (fun i _ hi => h1 i hi) (by simp)).symm)
  · have hne : ∀ i, x i ≠ 0 := by
      intro i hi
      obtain ⟨j, hj⟩ := Fintype.exists_ne_of_one_lt_card (by omega) i
      exact hc (by rw [← h i j hj.symm, hi, zero_mul])
    have heq : ∀ i j, x i = x j := by
      intro i j
      obtain ⟨k, hk⟩ : ∃ k, k ∉ ({i, j} : Finset ι) := by
        by_contra hcon
        have h2 : (univ : Finset ι) ⊆ {i, j} := fun k _ => not_not.1 fun hk => hcon ⟨k, hk⟩
        have h3 := (card_le_card h2).trans card_le_two
        rw [card_univ] at h3
        omega
      simp only [mem_insert, mem_singleton, not_or] at hk
      exact mul_right_cancel₀ (hne k) ((h i k (Ne.symm hk.1)).trans (h j k (Ne.symm hk.2)).symm)
    intro i
    have h4 : (Fintype.card ι : R) * x i = 0 := by
      rw [← h0, sum_congr rfl fun j _ => heq j i, sum_const, card_univ, nsmul_eq_mul]
    exact (mul_eq_zero.1 h4).resolve_left hR

/-- **All pairs together** count the squares and nothing else. -/
theorem pairs_of_a_line [DecidableEq ι] (x : ι → R) (h0 : ∑ i, x i = 0) :
    ∑ i, ∑ j ∈ univ.erase i, x i * x j = -∑ i, x i * x i := by
  have h1 : ∀ i, ∑ j ∈ univ.erase i, x i * x j = -(x i * x i) := by
    intro i
    have h2 := add_sum_erase univ (fun j => x i * x j) (mem_univ i)
    simp only [← mul_sum, h0, mul_zero] at h2 ⊢
    linear_combination h2
  rw [sum_congr rfl fun i _ => h1 i, sum_neg_distrib]

end Line

section Strands

variable {R : Type*} [CommRing R]

/-- **All pairs of letters alike, exactly under one scale.** The three exponents belong to a pair in the first strand, a mixed pair and a
pair in the second strand. -/
theorem all_pairs_alike_iff [IsDomain R] {d e v w : R} (t : R) (hd : d ≠ 0) (he : e ≠ 0) (hv : d * v = -1) (hw : e * w = -1) :
    (v + e * e * t = e * (-d) * t ∧ w + (-d) * (-d) * t = e * (-d) * t) ↔ d * e * (d + e) * t = 1 := by
  constructor
  · rintro ⟨h, -⟩
    linear_combination d * h - hv
  · intro h
    exact ⟨mul_left_cancel₀ hd (by linear_combination hv + h), mul_left_cancel₀ he (by linear_combination hw + h)⟩

/-- **The common exponent** is minus one over the number of letters. -/
theorem weight_of_all_pairs {d e t : R} (h : d * e * (d + e) * t = 1) : (d + e) * (e * (-d) * t) = -1 := by
  linear_combination -h

/-- **Degrees two and three.** -/
theorem all_pairs_two_three (t : ℚ) :
    (-1 / 2 + 3 * 3 * t = 3 * (-2) * t ∧ -1 / 3 + (-2) * (-2) * t = 3 * (-2) * t) ↔ 3 * (-2) * t = -1 / 5 := by
  have h := all_pairs_alike_iff (d := 2) (e := 3) (v := -1 / 2) (w := -1 / 3) t (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [h]
  exact ⟨fun h1 => by linear_combination (-1 / 5) * h1, fun h1 => by linear_combination (-5) * h1⟩

end Strands

end QOU.Electromagnetism.PairsOfLetters
