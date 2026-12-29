/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.MixedJacobiTrudi
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.BigOperators.Fin

set_option autoImplicit false

/-!
# The eigenvalue for a pair of partitions

For partitions `lam` with at most `k` parts and `mu` with at most `k'` parts, `index` is the index vector
of Hadji and Morton: the diagonal subscripts of the determinant are the parts of `mu` in reverse order in
the `k'` starred rows, then the parts of `lam`. The scalar `value` of `mixed_eigen` for it is a sum over the
contents of the cells (`value_index`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3.1
-/

namespace MathlibExt.MeridianDeterminant

open Finset

variable {R : Type*} [CommRing R]

/-- the first `k'` rows are starred -/
def stars (k' k : ℕ) (i : Fin (k' + k)) : Bool := decide ((i : ℕ) < k')

/-- the index vector of a pair of partitions -/
def index (lam mu : YoungDiagram) (k' k : ℕ) (i : Fin (k' + k)) : ℤ :=
  if (i : ℕ) < k' then mu.rowLen (k' - 1 - i) + i else lam.rowLen (i - k') - i

/-- the content sums of a pair of partitions, `s_{lam,mu}` -/
def contentValue (s v : Rˣ) (δ : R) (lam mu : YoungDiagram) : R :=
  ((s : R) - ((s⁻¹ : Rˣ) : R)) *
    (((v⁻¹ : Rˣ) : R) * ∑ c ∈ lam.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) -
      v * ∑ c ∈ mu.cells, ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R)) + δ

theorem sum_cells (lam : YoungDiagram) (k : ℕ) (hk : ∀ i, k ≤ i → lam.rowLen i = 0) (f : ℕ → ℕ → R) :
    ∑ c ∈ lam.cells, f c.1 c.2 = ∑ i ∈ range k, ∑ j ∈ range (lam.rowLen i), f i j := by
  rw [sum_sigma']
  refine sum_nbij' (fun c => ⟨c.1, c.2⟩) (fun c => (c.1, c.2)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ hc
    have hj : j < lam.rowLen i := YoungDiagram.mem_iff_lt_rowLen.1 hc
    refine mem_sigma.2 ⟨mem_range.2 (not_le.1 fun h => ?_), mem_range.2 hj⟩
    rw [hk i h] at hj; omega
  · rintro ⟨i, j⟩ hc
    exact YoungDiagram.mem_iff_lt_rowLen.2 (mem_range.1 (mem_sigma.1 hc).2)
  · intro _ _; rfl
  · intro _ _; rfl
  · intro _ _; rfl

theorem zadd (s : Rˣ) (a b : ℤ) : ((s ^ (a + b) : Rˣ) : R) = ((s ^ a : Rˣ) : R) * ((s ^ b : Rˣ) : R) := by
  rw [zpow_add, Units.val_mul]

theorem row_up (s : Rˣ) (i : ℤ) (m : ℕ) :
    ((s : R) - ((s⁻¹ : Rˣ) : R)) * ∑ j ∈ range m, ((s ^ (2 * ((j : ℤ) - i)) : Rˣ) : R) =
      ((s ^ (2 * ((m : ℤ) - i) - 1) : Rˣ) : R) - ((s ^ (-2 * i - 1) : Rˣ) : R) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [sum_range_succ, mul_add, ih]
    have h1 := zadd s (2 * ((m : ℤ) - i)) 1
    have h2 := zadd s (2 * ((m : ℤ) - i)) (-1)
    rw [zpow_one] at h1
    rw [zpow_neg_one] at h2
    rw [show 2 * (((m + 1 : ℕ) : ℤ) - i) - 1 = 2 * ((m : ℤ) - i) + 1 by push_cast; ring, h1,
      show 2 * ((m : ℤ) - i) - 1 = 2 * ((m : ℤ) - i) + -1 by ring, h2]
    ring

theorem row_down (s : Rˣ) (i : ℤ) (m : ℕ) :
    ((s : R) - ((s⁻¹ : Rˣ) : R)) * ∑ j ∈ range m, ((s ^ (-2 * ((j : ℤ) - i)) : Rˣ) : R) =
      ((s ^ (2 * i + 1) : Rˣ) : R) - ((s ^ (2 * i + 1 - 2 * (m : ℤ)) : Rˣ) : R) := by
  have h := row_up s⁻¹ i m
  have e : ∀ n : ℤ, (s⁻¹) ^ n = s ^ (-n) := fun n => inv_zpow' s n
  simp only [e, inv_inv] at h
  have h1 : ∀ j : ℕ, -(2 * ((j : ℤ) - i)) = -2 * ((j : ℤ) - i) := fun j => by ring
  simp only [h1] at h
  rw [show -(2 * ((m : ℤ) - i) - 1) = 2 * i + 1 - 2 * (m : ℤ) by ring,
    show -(-2 * i - 1) = 2 * i + 1 by ring] at h
  linear_combination -h

/-- the part of the scalar that does not depend on the partitions -/
theorem rest (s v : Rˣ) (δ : R) (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
    (k' k : ℕ) :
    ((s ^ (-2 * (k' : ℤ)) : Rˣ) : R) * (δ - v * s * ∑ j ∈ range (k' + k), (s : R) ^ (2 * j)) =
      δ - ((v⁻¹ : Rˣ) : R) * ∑ p ∈ range k', ((s ^ (-2 * (p : ℤ) - 1) : Rˣ) : R) -
        v * ∑ p ∈ range k, ((s ^ (2 * (p : ℤ) + 1) : Rˣ) : R) := by
  induction k' with
  | zero =>
    have : ∀ p : ℕ, ((s ^ (2 * (p : ℤ) + 1) : Rˣ) : R) = (s : R) ^ (2 * p) * s := fun p => by
      rw [zadd, zpow_one]; norm_cast
    simp only [this, ← sum_mul]
    simp; ring
  | succ k' ih =>
    have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
    have h1 : ∑ j ∈ range (k' + 1 + k), (s : R) ^ (2 * j) =
        1 + (s : R) ^ 2 * ∑ j ∈ range (k' + k), (s : R) ^ (2 * j) := by
      rw [show k' + 1 + k = (k' + k) + 1 by ring, sum_range_succ', mul_sum, add_comm]
      simp only [mul_zero, pow_zero]
      congr 1
      exact sum_congr rfl fun j _ => by ring
    have h2 : ((s ^ (-2 * ((k' + 1 : ℕ) : ℤ)) : Rˣ) : R) =
        ((s ^ (-2 * (k' : ℤ)) : Rˣ) : R) * ((s⁻¹ : Rˣ) : R) ^ 2 := by
      rw [show -2 * ((k' + 1 : ℕ) : ℤ) = -2 * (k' : ℤ) + (-1 + -1) by push_cast; ring, zadd, zadd,
        zpow_neg_one, pow_two]
    have h3 : ((s ^ (-2 * (k' : ℤ) - 1) : Rˣ) : R) =
        ((s ^ (-2 * (k' : ℤ)) : Rˣ) : R) * ((s⁻¹ : Rˣ) : R) := by
      rw [show -2 * (k' : ℤ) - 1 = -2 * (k' : ℤ) + -1 by ring, zadd, zpow_neg_one]
    rw [h1, h2, sum_range_succ, h3]
    generalize ((s ^ (-2 * (k' : ℤ)) : Rˣ) : R) = X at *
    generalize ∑ j ∈ range (k' + k), (s : R) ^ (2 * j) = Y at *
    linear_combination ih - X * ((s⁻¹ : Rˣ) : R) * hδ +
      (X * δ - X * v * ((s⁻¹ : Rˣ) : R) - X * v * s * Y * (s * ((s⁻¹ : Rˣ) : R) + 1)) * hs

/-- **The eigenvalue in terms of contents** -/
theorem value_index (s v : Rˣ) {δ : R}
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v) (lam mu : YoungDiagram) {k' k : ℕ}
    (hl : ∀ i, k ≤ i → lam.rowLen i = 0) (hm : ∀ i, k' ≤ i → mu.rowLen i = 0) :
    value s v δ (stars k' k) (index lam mu k' k) = contentValue s v δ mu lam := by
  have hc : (univ.filter fun i : Fin (k' + k) => stars k' k i = true).card = k' := by
    rw [card_filter, Fin.sum_univ_add]
    simp [stars]
  have c1 := sum_cells (R := R) mu k' hm (fun i j => ((s ^ (2 * ((j : ℤ) - i)) : Rˣ) : R))
  have c2 := sum_cells (R := R) lam k hl (fun i j => ((s ^ (-2 * ((j : ℤ) - i)) : Rˣ) : R))
  beta_reduce at c1 c2
  have hr := rest s v δ hδ k' k
  have a1 : ∑ i : Fin k', rowWeight s v (stars k' k) (index lam mu k' k) (Fin.castAdd k i) =
      ((s ^ (2 * (k' : ℤ)) : Rˣ) : R) * (((v⁻¹ : Rˣ) : R) *
        ∑ p ∈ range k', ((s ^ (2 * ((mu.rowLen p : ℤ) - p) - 1) : Rˣ) : R)) := by
    rw [← sum_range_reflect, ← Fin.sum_univ_eq_sum_range
      (fun p => ((s ^ (2 * ((mu.rowLen (k' - 1 - p) : ℤ) - ((k' - 1 - p : ℕ) : ℤ)) - 1) : Rˣ) : R)) k',
      mul_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    have hi := i.2
    simp only [rowWeight, stars, index, Fin.coe_castAdd, hi, decide_true, if_true, Units.val_mul]
    rw [mul_left_comm, ← zadd]
    congr 3
    push_cast [Nat.cast_sub (show (i : ℕ) ≤ k' - 1 by omega), Nat.cast_sub (show 1 ≤ k' by omega)]
    ring
  have a2 : ∑ i : Fin k, rowWeight s v (stars k' k) (index lam mu k' k) (Fin.natAdd k' i) =
      ((s ^ (2 * (k' : ℤ)) : Rˣ) : R) * (v *
        ∑ p ∈ range k, ((s ^ (2 * (p : ℤ) + 1 - 2 * (lam.rowLen p : ℤ)) : Rˣ) : R)) := by
    rw [← Fin.sum_univ_eq_sum_range
      (fun p => ((s ^ (2 * (p : ℤ) + 1 - 2 * (lam.rowLen p : ℤ)) : Rˣ) : R)) k, mul_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    simp only [rowWeight, stars, index, Fin.coe_natAdd, show ¬ k' + (i : ℕ) < k' by omega,
      decide_false, if_false, Bool.false_eq_true, Units.val_mul, Nat.add_sub_cancel_left]
    rw [mul_left_comm, ← zadd]
    congr 3
    push_cast; ring
  have hk : ((s ^ (-2 * (k' : ℤ)) : Rˣ) : R) * ((s ^ (2 * (k' : ℤ)) : Rˣ) : R) = 1 := by
    rw [← zadd, show -2 * (k' : ℤ) + 2 * k' = 0 by ring, zpow_zero, Units.val_one]
  have b1 : ((s : R) - ((s⁻¹ : Rˣ) : R)) * ∑ c ∈ mu.cells, ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) =
      ∑ p ∈ range k', ((s ^ (2 * ((mu.rowLen p : ℤ) - p) - 1) : Rˣ) : R) -
        ∑ p ∈ range k', ((s ^ (-2 * (p : ℤ) - 1) : Rˣ) : R) := by
    rw [c1, mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun p _ => row_up s p _
  have b2 : ((s : R) - ((s⁻¹ : Rˣ) : R)) * ∑ c ∈ lam.cells, ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) =
      ∑ p ∈ range k, ((s ^ (2 * (p : ℤ) + 1) : Rˣ) : R) -
        ∑ p ∈ range k, ((s ^ (2 * (p : ℤ) + 1 - 2 * (lam.rowLen p : ℤ)) : Rˣ) : R) := by
    rw [c2, mul_sum, ← sum_sub_distrib]; exact sum_congr rfl fun p _ => row_down s p _
  rw [value, hc, Fin.sum_univ_add, a1, a2, contentValue]
  linear_combination hr - ((v⁻¹ : Rˣ) : R) * b1 + v * b2 +
    (((v⁻¹ : Rˣ) : R) * (∑ p ∈ range k', ((s ^ (2 * ((mu.rowLen p : ℤ) - p) - 1) : Rˣ) : R)) +
      v * ∑ p ∈ range k, ((s ^ (2 * (p : ℤ) + 1 - 2 * (lam.rowLen p : ℤ)) : Rˣ) : R)) * hk

theorem contentValue_inv (s v : Rˣ) (δ : R) (lam mu : YoungDiagram) :
    contentValue s⁻¹ v⁻¹ δ mu lam = contentValue s v δ lam mu := by
  have e : ∀ n : ℤ, (s⁻¹) ^ n = s ^ (-n) := fun n => inv_zpow' s n
  simp only [contentValue, e, inv_inv, neg_mul, neg_neg]
  ring

end MathlibExt.MeridianDeterminant
