/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QDifferenceModule.HypergeometricDuality

set_option autoImplicit false

/-!
# The rows of the companion matrix

* `companionRow_mul`: the companion matrix moves the values of a solution by one step;
* `companionRow_injective`: a vector is determined by its product with the companion matrix;
* `intertwine_step`: one step of the shift, for a matrix that intertwines two companion matrices.
-/

namespace MathlibExt.QDifference

open Polynomial Finset

variable {K L : Type*} [CommRing K] [CommRing L] {n : ℕ}

theorem map_ringInverse (f : K →+* L) {x : K} (hx : IsUnit x) :
    f (Ring.inverse x) = Ring.inverse (f x) := by
  obtain ⟨u, rfl⟩ := hx
  rw [Ring.inverse_unit]
  exact (Ring.inverse_unit (Units.map (f : K →* L) u)).symm

theorem map_companionRow (f : K →+* L) {c : ℕ → K} (hc : IsUnit (c (n + 1))) (i j : Fin (n + 1)) :
    f (companionRow c i j) = companionRow (fun k => f (c k)) i j := by
  unfold companionRow
  split_ifs <;> simp [map_ringInverse f hc]

/-- The companion matrix moves the values of a solution by one step. -/
theorem companionRow_mul {c y : ℕ → K} (hc : IsUnit (c (n + 1)))
    (hy : ∑ s ∈ range (n + 2), c s * y s = 0) (i : Fin (n + 1)) :
    ∑ k, companionRow c i k * y k = y (i + 1) := by
  unfold companionRow
  by_cases hi : (i : ℕ) < n
  · simp only [if_pos hi]
    rw [sum_eq_single (⟨i + 1, by omega⟩ : Fin (n + 1)) (fun k _ hk => by
      rw [if_neg (fun h => hk (Fin.ext h)), zero_mul]) (by simp)]
    simp
  · simp only [if_neg hi]
    have h1 : (i : ℕ) = n := by have := i.2; omega
    rw [sum_range_succ, ← Fin.sum_univ_eq_sum_range (fun k => c k * y k)] at hy
    have h2 := Ring.inverse_mul_cancel _ hc
    have h3 : ∑ k : Fin (n + 1), -(Ring.inverse (c (n + 1)) * c k) * y k
        = -Ring.inverse (c (n + 1)) * ∑ k : Fin (n + 1), c k * y k := by
      rw [mul_sum]; exact sum_congr rfl fun k _ => by ring
    rw [h3, h1]
    linear_combination -Ring.inverse (c (n + 1)) * hy + y (n + 1) * h2

/-- The transpose of a companion matrix with units at both ends is injective. -/
theorem companionRow_injective {c x : ℕ → K} (hc : IsUnit (c (n + 1))) (h0 : IsUnit (c 0))
    (hx : ∀ i : Fin (n + 1), ∑ k : Fin (n + 1), companionRow c k i * x k = 0) :
    ∀ k : Fin (n + 1), x k = 0 := by
  have h1 : ∀ i : Fin (n + 1), (∑ k : Fin n, (if (i : ℕ) = k + 1 then 1 else 0) * x k)
      - Ring.inverse (c (n + 1)) * c i * x n = 0 := fun i => by
    have := hx i
    rw [Fin.sum_univ_castSucc] at this
    simpa [companionRow, sub_eq_add_neg] using this
  have hn : x n = 0 := by
    have h2 := h1 0
    simp only [Fin.val_zero, (Nat.succ_ne_zero _).symm, if_false, zero_mul, sum_const_zero,
      zero_sub, neg_eq_zero] at h2
    exact ((hc.ringInverse.mul h0).mul_right_eq_zero).1 h2
  intro k
  refine Fin.lastCases (by simpa using hn) (fun k => ?_) k
  have h2 := h1 k.succ
  rw [hn, mul_zero, sub_zero, sum_eq_single k (fun m _ hm => by
    rw [if_neg (fun h => hm (Fin.ext (by simpa using h.symm))), zero_mul]) (by simp)] at h2
  simpa using h2

/-- Two vectors with the same image under the transpose of a companion matrix are equal. -/
theorem companionRow_injective' {c x y : ℕ → K} (hc : IsUnit (c (n + 1))) (h0 : IsUnit (c 0))
    (hx : ∀ i : Fin (n + 1), ∑ k : Fin (n + 1), companionRow c k i * x k
      = ∑ k : Fin (n + 1), companionRow c k i * y k) (k : Fin (n + 1)) : x k = y k := by
  have := companionRow_injective (x := fun k => x k - y k) hc h0 (fun i => by
    simp only [mul_sub, sum_sub_distrib, hx, sub_self]) k
  exact sub_eq_zero.1 this

/-- One step of the shift, for a matrix that intertwines two companion matrices. -/
theorem intertwine_step (C D S S' : Fin (n + 1) → Fin (n + 1) → K) (u u' : Fin (n + 1) → K)
    (h : ∀ i j, ∑ k, C k i * S k j = ∑ k, S' i k * D k j) (hu : ∀ l, ∑ k, D l k * u k = u' l)
    (i : Fin (n + 1)) : ∑ m, C m i * ∑ l, S m l * u l = ∑ l, S' i l * u' l := by
  simp only [← hu, mul_sum]
  rw [sum_comm]
  conv_rhs => rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  have := congrArg (· * u j) (h i j)
  simp only [sum_mul] at this
  simpa only [mul_assoc] using this

end MathlibExt.QDifference
