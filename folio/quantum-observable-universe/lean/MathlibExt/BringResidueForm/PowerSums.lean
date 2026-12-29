/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringResidueForm
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.CharZero.Defs
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# Points of Bring's curve, as algebra

Let `v` have five entries in a domain of characteristic zero, with `Σ vᵢ = Σ vᵢ² = Σ vᵢ³ = 0`.

* `exists_van_ne_zero`: if `v ≠ 0`, then three of the entries are pairwise different.
* `eq_of_sum_mul_eq_zero`: if `Σ aᵢ vᵢ = 0` for all such `v`, then all `aᵢ` are equal.

**Why.** If `a ≠ 0` and `b` were the only values, then `Σ (vᵢ - a)(vᵢ - b) = 5 a b` gives `b = 0`, and the sum of the entries would
be a positive multiple of `a`. For the second result, take for `v` the powers of a fifth root of unity in any order, and exchange
two of them.
-/

set_option autoImplicit false

namespace MathlibExt.BringResidueForm

open Equiv Finset

variable {R : Type*} [CommRing R] [IsDomain R]

theorem exists_perm : ∀ i j k : Fin 5, i ≠ j → i ≠ k → j ≠ k → ∃ π : Perm (Fin 5), π 2 = i ∧ π 3 = j ∧ π 4 = k := by
  decide +kernel

/-- **Three coordinates of a point are pairwise different.** -/
theorem exists_van_ne_zero [CharZero R] {v : Fin 5 → R} (hv : v ≠ 0) (h1 : ∑ i, v i = 0) (h2 : ∑ i, v i ^ 2 = 0) :
    ∃ π : Perm (Fin 5), van (v ∘ π) ≠ 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  replace hi : v i ≠ 0 := hi
  obtain ⟨j, hj⟩ : ∃ j, v j ≠ v i := by
    by_contra! h
    rw [sum_congr rfl fun k _ => h k, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
    exact (mul_ne_zero (by norm_num) hi) h1
  obtain ⟨k, hk⟩ : ∃ k, v k ≠ v i ∧ v k ≠ v j := by
    by_contra! h
    have h3 : ∀ k, (v k - v i) * (v k - v j) = 0 := fun k => by
      by_cases e : v k = v i
      · rw [e, sub_self, zero_mul]
      · rw [h k e, sub_self, mul_zero]
    have h4 : 5 * (v i * v j) = 0 := by
      have h5 := sum_eq_zero (s := univ) fun k _ => h3 k
      rw [Fin.sum_univ_five] at h1 h2 h5
      linear_combination h5 - h2 + (v i + v j) * h1
    have h5 : v j = 0 := (mul_eq_zero.1 ((mul_eq_zero.1 h4).resolve_left (by norm_num))).resolve_left hi
    have h6 : ∀ k, ∃ n : ℕ, v k = n * v i ∧ (k = i → n = 1) := fun k => by
      by_cases e : v k = v i
      · exact ⟨1, by rw [Nat.cast_one, one_mul, e], fun _ => rfl⟩
      · exact ⟨0, by rw [Nat.cast_zero, zero_mul, h k e, h5], fun h7 => absurd (congrArg v h7) e⟩
    choose n hn hn1 using h6
    rw [sum_congr rfl fun k _ => hn k, ← sum_mul, ← Nat.cast_sum] at h1
    have h7 := Nat.cast_eq_zero.1 ((mul_eq_zero.1 h1).resolve_right hi)
    have h8 := (sum_eq_zero_iff.1 h7) i (mem_univ i)
    rw [hn1 i rfl] at h8
    exact one_ne_zero h8
  obtain ⟨π, e1, e2, e3⟩ := exists_perm i j k (fun e => hj (e ▸ rfl)) (fun e => hk.1 (e ▸ rfl)) fun e => hk.2 (e ▸ rfl)
  refine ⟨π, ?_⟩
  unfold van
  simp only [Function.comp_apply, e1, e2, e3]
  exact mul_ne_zero (mul_ne_zero (sub_ne_zero.2 hj) (sub_ne_zero.2 hk.1)) (sub_ne_zero.2 hk.2)

/-- **The points of the curve span the space of all `v` with `Σ vᵢ = 0`**: a linear form that is zero at them has equal coefficients. -/
theorem eq_of_sum_mul_eq_zero {ζ : R} (hζ : IsPrimitiveRoot ζ 5) {a : Fin 5 → R}
    (h : ∀ v : Fin 5 → R, v ≠ 0 → ∑ i, v i = 0 → ∑ i, v i ^ 2 = 0 → ∑ i, v i ^ 3 = 0 → ∑ i, a i * v i = 0) (i j : Fin 5) :
    a i = a j := by
  by_cases hij : i = j
  · rw [hij]
  have hs : ∀ n : ℕ, 0 < n → n < 5 → ∑ i : Fin 5, (ζ ^ (i : ℕ)) ^ n = 0 := fun n h0 h5 => by
    have h1 : (ζ ^ n) ≠ 1 := hζ.pow_ne_one_of_pos_of_lt h0.ne' h5
    have h2 := mul_geom_sum (ζ ^ n) 5
    rw [← pow_mul, mul_comm n, pow_mul, hζ.pow_eq_one, one_pow, sub_self] at h2
    rw [Fin.sum_univ_eq_sum_range (fun i => (ζ ^ i) ^ n)]
    refine Eq.trans (sum_congr rfl fun i _ => ?_) ((mul_eq_zero.1 h2).resolve_left (sub_ne_zero.2 h1))
    rw [← pow_mul, ← pow_mul, mul_comm]
  let v : Fin 5 → R := fun i => ζ ^ (i : ℕ)
  have hz : ∀ σ : Perm (Fin 5), ∑ i, a i * v (σ i) = 0 := fun σ => by
    refine h (fun i => v (σ i)) (fun e => ?_) ?_ ?_ ?_
    · have h0 := congrFun e (σ⁻¹ 0)
      simp only [Perm.inv_def, Equiv.apply_symm_apply, Pi.zero_apply, v] at h0
      simp at h0
    · refine (Equiv.sum_comp σ v).trans ?_
      simpa using hs 1 one_pos (by norm_num)
    · exact (Equiv.sum_comp σ fun i => v i ^ 2).trans (hs 2 two_pos (by norm_num))
    · exact (Equiv.sum_comp σ fun i => v i ^ 3).trans (hs 3 three_pos (by norm_num))
  have h3 : ∑ k, a k * (v k - v (swap i j k)) = 0 := by
    simp only [mul_sub, sum_sub_distrib]
    rw [hz (swap i j), sub_zero]
    exact hz 1
  have h4 : ∑ k, a k * (v k - v (swap i j k)) = a i * (v i - v j) + a j * (v j - v i) := by
    refine Eq.trans (sum_eq_add_of_mem i j (mem_univ _) (mem_univ _) hij fun k _ hk => ?_) ?_
    · rw [swap_apply_of_ne_of_ne hk.1 hk.2, sub_self, mul_zero]
    · rw [swap_apply_left, swap_apply_right]
  have h5 : v i - v j ≠ 0 := sub_ne_zero.2 fun e => hij (Fin.ext (hζ.pow_inj i.2 j.2 e))
  refine sub_eq_zero.1 ((mul_eq_zero.1 (?_ : (a i - a j) * (v i - v j) = 0)).resolve_right h5)
  linear_combination h3 - h4

end MathlibExt.BringResidueForm
