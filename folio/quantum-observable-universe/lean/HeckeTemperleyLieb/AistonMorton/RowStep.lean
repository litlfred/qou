/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.BigOperators.GroupWithZero.Action

/-!
# The eigenvalue of a Murphy element from one row to the next

Let `g_0, …, g_{N-1}` satisfy the braid relations and `g² = z g + 1`, `z = s - s⁻¹`. The Murphy elements
are `A_0 = 0`, `A_{k+1} = g_k A_k g_k + g_k`; `A_k` is the sum of the positive transposition braids
`ω_{(i k)}`, `i < k` (Aiston-Morton, Section 5).

Let `x` be an element with `x g_i = s x` for the generators inside a row, and let `Z` be a submodule that is
closed under multiplication on the right. If `x A_k ≡ a x (mod Z)`, then

* `murphyAdd_next`: `x A_{k+1} ≡ (s² a + s) x` when `x g_k = s x`, one step to the right in a row;
* `murphyAdd_row`: `x A_{u+m} ≡ (s⁻² a - s⁻¹) x`, one step down, from the first cell `u` of a row of length
  `m` to the first cell `u + m` of the next row, when `Z` contains `x` times the sum of the coset
  representatives of the row in the row with one more cell.

For `a = s^c [c]` these are the values at the contents `c + 1` and `c - 1`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton.RowStep

open Finset

section Words

variable {H : Type*} [Ring H] (g : ℕ → H)

/-- `g_{a+k-1} ⋯ g_a`. -/
def dn (a : ℕ) : ℕ → H
  | 0 => 1
  | k + 1 => g (a + k) * dn a k

/-- `g_a ⋯ g_{a+k-1}`. -/
def up (a : ℕ) : ℕ → H
  | 0 => 1
  | k + 1 => up a k * g (a + k)

/-- The additive Murphy elements. -/
def murphyAdd : ℕ → H
  | 0 => 0
  | k + 1 => g k * murphyAdd k * g k + g k

theorem dn_shift (a k : ℕ) : dn g a (k + 1) = dn g (a + 1) k * g a := by
  induction k with
  | zero => simp [dn]
  | succ k ih =>
    rw [dn, ih, dn, mul_assoc, show a + (k + 1) = a + 1 + k by ring]

theorem up_shift (a k : ℕ) : up g a (k + 1) = g a * up g (a + 1) k := by
  induction k with
  | zero => simp [up]
  | succ k ih =>
    rw [up, ih, up, mul_assoc, show a + (k + 1) = a + 1 + k by ring]

/-- The palindrome `g_{a+k} ⋯ g_a ⋯ g_{a+k}`, the transposition braid `ω_{(a, a+k+1)}`. -/
def pal (a k : ℕ) : H := dn g (a + 1) k * up g a (k + 1)

variable {g} {N : ℕ}
variable (hbraid : ∀ i, i + 1 < N → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
variable (hfar : ∀ i j, i + 2 ≤ j → j < N → g i * g j = g j * g i)
include hfar

theorem dn_comm (a k j : ℕ) (h : a + k + 1 ≤ j) (hj : j < N) : dn g a k * g j = g j * dn g a k := by
  induction k with
  | zero => simp [dn]
  | succ k ih =>
    rw [dn, mul_assoc, ih (by omega), ← mul_assoc, hfar _ _ (by omega) hj, mul_assoc]

theorem up_comm (a k j : ℕ) (h : a + k + 1 ≤ j) (hj : j < N) : up g a k * g j = g j * up g a k := by
  induction k with
  | zero => simp [up]
  | succ k ih =>
    rw [up, mul_assoc, hfar _ _ (by omega) hj, ← mul_assoc, ih (by omega), mul_assoc]

theorem murphyAdd_comm (k j : ℕ) (h : k + 1 ≤ j) (hj : j < N) :
    murphyAdd g k * g j = g j * murphyAdd g k := by
  induction k with
  | zero => simp [murphyAdd]
  | succ k ih =>
    have h1 := hfar k j (by omega) hj
    have h2 := ih (by omega)
    have h3 : g k * murphyAdd g k * g k * g j = g j * (g k * murphyAdd g k * g k) := by
      calc g k * murphyAdd g k * g k * g j = g k * murphyAdd g k * (g k * g j) := by
            rw [mul_assoc]
        _ = g k * (murphyAdd g k * g j) * g k := by rw [h1]; noncomm_ring
        _ = g k * g j * murphyAdd g k * g k := by rw [h2]; noncomm_ring
        _ = g j * (g k * murphyAdd g k * g k) := by rw [h1]; noncomm_ring
    rw [murphyAdd, add_mul, mul_add, h1, h3]

theorem murphyAdd_comm_dn (u k : ℕ) (h : u + 1 + k ≤ N) :
    murphyAdd g u * dn g (u + 1) k = dn g (u + 1) k * murphyAdd g u := by
  induction k with
  | zero => simp [dn]
  | succ k ih =>
    rw [dn, ← mul_assoc, murphyAdd_comm hfar u _ (by omega) (by omega), mul_assoc, ih (by omega),
      ← mul_assoc]

include hbraid in
/-- The two ways to write a transposition braid. -/
theorem pal_eq (a k : ℕ) (h : a + k + 1 ≤ N) : pal g a k = up g a k * dn g a (k + 1) := by
  induction k with
  | zero => simp [pal, dn, up]
  | succ k ih =>
    have h1 : pal g a (k + 1) = g (a + k + 1) * pal g a k * g (a + k + 1) := by
      rw [pal, dn, up, pal, show a + 1 + k = a + k + 1 by ring, show a + (k + 1) = a + k + 1 by ring]
      noncomm_ring
    rw [h1, ih (by omega), dn, up, dn, dn, show a + (k + 1) = a + k + 1 by ring]
    have h2 := up_comm hfar a k (a + k + 1) le_rfl (by omega)
    have h3 := dn_comm hfar a k (a + k + 1) le_rfl (by omega)
    have h4 := hbraid (a + k) (by omega)
    calc g (a + k + 1) * (up g a k * (g (a + k) * dn g a k)) * g (a + k + 1)
        = (g (a + k + 1) * up g a k) * g (a + k) * (dn g a k * g (a + k + 1)) := by noncomm_ring
      _ = up g a k * (g (a + k + 1) * g (a + k) * g (a + k + 1)) * dn g a k := by
          rw [← h2, h3]; noncomm_ring
      _ = up g a k * g (a + k) * (g (a + k + 1) * (g (a + k) * dn g a k)) := by
          rw [← h4]; noncomm_ring

omit hfar in
/-- The Murphy element at the end of a row of length `m` that starts at `u`: the string winds around the
strings before `u`, or around one string of the row. -/
theorem murphyAdd_add (u m : ℕ) : murphyAdd g (u + m) = dn g u m * murphyAdd g u * up g u m
    + ∑ j ∈ range m, pal g (u + j) (m - 1 - j) := by
  induction m with
  | zero => simp [dn, up]
  | succ m ih =>
    have h1 : ∀ j ∈ range m, pal g (u + j) (m + 1 - 1 - j)
        = g (u + m) * pal g (u + j) (m - 1 - j) * g (u + m) := fun j hj => by
      have hj' := mem_range.mp hj
      rw [show m + 1 - 1 - j = (m - 1 - j) + 1 by omega, pal, dn, up, pal,
        show u + j + 1 + (m - 1 - j) = u + m by omega, show u + j + ((m - 1 - j) + 1) = u + m by omega]
      noncomm_ring
    rw [← add_assoc, murphyAdd, ih, sum_range_succ, sum_congr rfl h1, ← Finset.sum_mul, ← Finset.mul_sum,
      show m + 1 - 1 - m = 0 by omega, pal, dn, dn, up, up, up]
    simp only [add_zero, one_mul]
    noncomm_ring

omit hfar in
theorem dn_mul_up {z : H} (hz : ∀ k, Commute z (g k)) (hquad : ∀ k, k < N → g k * g k = z * g k + 1)
    (u m : ℕ) (h : u + m ≤ N) :
    dn g u m * up g u m = 1 + z * ∑ j ∈ range m, pal g (u + j) (m - 1 - j) := by
  induction m generalizing u with
  | zero => simp [dn, up]
  | succ m ih =>
    have h0 : Commute z (dn g (u + 1) m) := by
      clear ih h
      induction m with
      | zero => exact Commute.one_right z
      | succ m ih' => exact (hz _).mul_right ih'
    have h1 : dn g (u + 1) m * (z * g u) * up g (u + 1) m = z * pal g u m := by
      rw [pal, up_shift, ← mul_assoc, ← h0.eq]
      noncomm_ring
    have h2 : ∑ j ∈ range (m + 1), pal g (u + j) (m + 1 - 1 - j)
        = (∑ j ∈ range m, pal g (u + 1 + j) (m - 1 - j)) + pal g u m := by
      rw [sum_range_succ']
      congr 1
      refine sum_congr rfl fun j _ => ?_
      rw [show u + (j + 1) = u + 1 + j by ring, show m + 1 - 1 - (j + 1) = m - 1 - j by omega]
    calc dn g u (m + 1) * up g u (m + 1)
        = dn g (u + 1) m * (g u * g u) * up g (u + 1) m := by rw [dn_shift, up_shift]; noncomm_ring
      _ = dn g (u + 1) m * (z * g u) * up g (u + 1) m + dn g (u + 1) m * up g (u + 1) m := by
          rw [hquad u (by omega)]; noncomm_ring
      _ = 1 + z * ∑ j ∈ range (m + 1), pal g (u + j) (m + 1 - 1 - j) := by
          rw [h1, ih (u + 1) (by omega), h2, mul_add]; abel

end Words

section Step

variable {K H : Type*} [CommRing K] [Ring H] [Algebra K H] {g : ℕ → H} {N : ℕ} {s si : K}
variable (hs : s * si = 1)
variable (hbraid : ∀ i, i + 1 < N → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1))
variable (hfar : ∀ i j, i + 2 ≤ j → j < N → g i * g j = g j * g i)
variable (hquad : ∀ k, k < N → g k * g k = (s - si) • g k + 1)
variable {x : H} {Z : Submodule K H} (hZ : ∀ a ∈ Z, ∀ h : H, a * h ∈ Z)

/-- The sum `∑_{j ≤ m} s^{m-j} g_{u+m-1} ⋯ g_{u+j}` of the coset representatives of a row of length `m` in a
row of length `m + 1`, for the generators `T = s g`. -/
def cosetSum (s : K) (g : ℕ → H) (u m : ℕ) : H := ∑ j ∈ range (m + 1), s ^ (m - j) • dn g (u + j) (m - j)

theorem cosetSum_succ (s : K) (g : ℕ → H) (u m : ℕ) :
    cosetSum s g u (m + 1) = cosetSum s g (u + 1) m + s ^ (m + 1) • dn g u (m + 1) := by
  rw [cosetSum, sum_range_succ', cosetSum]
  congr 1
  refine sum_congr rfl fun j _ => ?_
  rw [show u + (j + 1) = u + 1 + j by ring, show m + 1 - (j + 1) = m - j by omega]

include hZ in
theorem murphyAdd_next {k : ℕ} {a : K} (hx : x * g k = s • x) (h : x * murphyAdd g k - a • x ∈ Z) :
    x * murphyAdd g (k + 1) - (s ^ 2 * a + s) • x ∈ Z := by
  have h1 := Z.smul_mem s (hZ _ h (g k))
  have h2 : x * murphyAdd g (k + 1) - (s ^ 2 * a + s) • x
      = s • ((x * murphyAdd g k - a • x) * g k) := by
    rw [murphyAdd, mul_add, ← mul_assoc, ← mul_assoc, hx, sub_mul, smul_mul_assoc, smul_mul_assoc,
      smul_mul_assoc, hx]
    module
  rw [h2]
  exact h1

omit hs hbraid hfar hquad hZ in
theorem mul_up_eq (u m : ℕ) (hx : ∀ i, u ≤ i → i < u + m → x * g i = s • x) :
    x * up g u m = s ^ m • x := by
  induction m with
  | zero => simp [up]
  | succ m ih =>
    rw [up, ← mul_assoc, ih fun i h1 h2 => hx i h1 (by omega), smul_mul_assoc,
      hx _ (by omega) (by omega), smul_smul, pow_succ]

include hs hbraid hfar in
/-- The sum of the transposition braids inside the row. -/
theorem mul_sum_pal (u m : ℕ) (hm : u + m ≤ N) (hx : ∀ i, u ≤ i → i + 1 < u + m → x * g i = s • x) :
    x * ∑ j ∈ range m, pal g (u + j) (m - 1 - j) = si • (x * cosetSum s g u m - x) := by
  have h1 : ∀ j ∈ range m, x * pal g (u + j) (m - 1 - j)
      = si • (x * (s ^ (m - j) • dn g (u + j) (m - j))) := fun j hj => by
    have hj' := mem_range.mp hj
    rw [pal_eq hbraid hfar _ _ (by omega), ← mul_assoc,
      mul_up_eq (u + j) (m - 1 - j) fun i h1 h2 => hx i (by omega) (by omega),
      show m - j = m - 1 - j + 1 by omega, pow_succ, mul_smul_comm, smul_smul, smul_mul_assoc]
    congr 1
    linear_combination -s ^ (m - 1 - j) * hs
  rw [Finset.mul_sum, sum_congr rfl h1, ← Finset.smul_sum, ← Finset.mul_sum, cosetSum, sum_range_succ,
    Nat.sub_self, pow_zero, one_smul, dn, mul_add, mul_one, add_sub_cancel_right]

include hs hbraid hfar hquad hZ in
/-- One step down: from the first cell of a row of length `m + 1` to the first cell of the next row. -/
theorem murphyAdd_row (u m : ℕ) (hm : u + (m + 1) ≤ N)
    (hx : ∀ i, u ≤ i → i + 1 < u + (m + 1) → x * g i = s • x)
    (hS : x * cosetSum s g u (m + 1) ∈ Z) {a : K} (h : x * murphyAdd g u - a • x ∈ Z) :
    x * murphyAdd g (u + (m + 1)) - (si ^ 2 * a - si) • x ∈ Z := by
  have hpal := mul_sum_pal hs hbraid hfar u (m + 1) hm hx
  have hquad' : ∀ k, k < N → g k * g k = algebraMap K H (s - si) * g k + 1 := fun k hk => by
    rw [hquad k hk, Algebra.smul_def]
  have hR := dn_mul_up (z := algebraMap K H (s - si)) (fun k => Algebra.commutes _ _) hquad' u (m + 1) hm
  have hxR : x * (dn g u (m + 1) * up g u (m + 1))
      = x + (s - si) • (si • (x * cosetSum s g u (m + 1) - x)) := by
    rw [hR, mul_add, mul_one, ← hpal, ← Algebra.smul_def, mul_smul_comm]
  have hC := cosetSum_succ s g u m
  have hcomm : murphyAdd g u * cosetSum s g (u + 1) m = cosetSum s g (u + 1) m * murphyAdd g u := by
    rw [cosetSum, Finset.mul_sum, Finset.sum_mul]
    refine sum_congr rfl fun j hj => ?_
    have hj' := mem_range.mp hj
    rw [mul_smul_comm, smul_mul_assoc]
    congr 1
    -- the word uses generators from `u + 1 + j` on
    generalize hk : m - j = k
    have hk' : u + 1 + j + k ≤ N := by omega
    clear hk hj hj'
    induction k with
    | zero => simp [dn]
    | succ k ih =>
      rw [dn, ← mul_assoc, murphyAdd_comm hfar u _ (by omega) (by omega), mul_assoc, ih (by omega),
        ← mul_assoc]
  have hsm : s ^ (m + 1) * si ^ (m + 1) = 1 := by rw [← mul_pow, hs, one_pow]
  -- `x dn A_u up ≡ a x dn up`
  have e1 : x * (dn g u (m + 1) * murphyAdd g u * up g u (m + 1))
      = si ^ (m + 1) • (x * cosetSum s g u (m + 1) * (murphyAdd g u * up g u (m + 1)))
        - si ^ (m + 1) • ((x * murphyAdd g u - a • x) * (cosetSum s g (u + 1) m * up g u (m + 1)))
        - (si ^ (m + 1) * a) • (x * cosetSum s g u (m + 1) * up g u (m + 1))
        + a • (x * (dn g u (m + 1) * up g u (m + 1))) := by
    have e2 : x * murphyAdd g u * (cosetSum s g (u + 1) m * up g u (m + 1))
        = x * cosetSum s g (u + 1) m * (murphyAdd g u * up g u (m + 1)) := by
      rw [mul_assoc, ← mul_assoc (murphyAdd g u), hcomm]
      noncomm_ring
    rw [sub_mul, e2, hC]
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, smul_sub, smul_add, smul_smul]
    rw [show si ^ (m + 1) * s ^ (m + 1) = 1 by rw [mul_comm, hsm],
      show si ^ (m + 1) * a * s ^ (m + 1) = a by linear_combination a * hsm, one_smul]
    simp only [mul_assoc]
    abel
  rw [murphyAdd_add, mul_add, hpal, e1, hxR]
  have hfin : si ^ (m + 1) • (x * cosetSum s g u (m + 1) * (murphyAdd g u * up g u (m + 1)))
        - si ^ (m + 1) • ((x * murphyAdd g u - a • x) * (cosetSum s g (u + 1) m * up g u (m + 1)))
        - (si ^ (m + 1) * a) • (x * cosetSum s g u (m + 1) * up g u (m + 1))
        + a • (x + (s - si) • (si • (x * cosetSum s g u (m + 1) - x)))
        + si • (x * cosetSum s g u (m + 1) - x) - (si ^ 2 * a - si) • x
      = si ^ (m + 1) • (x * cosetSum s g u (m + 1) * (murphyAdd g u * up g u (m + 1)))
        - si ^ (m + 1) • ((x * murphyAdd g u - a • x) * (cosetSum s g (u + 1) m * up g u (m + 1)))
        - (si ^ (m + 1) * a) • (x * cosetSum s g u (m + 1) * up g u (m + 1))
        + (a * (s - si) * si + si) • (x * cosetSum s g u (m + 1)) := by
    linear_combination (norm := module) (-(a * hs)) • x
  rw [hfin]
  exact Z.add_mem (Z.sub_mem (Z.sub_mem (Z.smul_mem _ (hZ _ hS _)) (Z.smul_mem _ (hZ _ h _)))
    (Z.smul_mem _ (hZ _ hS _))) (Z.smul_mem _ hS)

end Step

end QOU.BraidKnot.AistonMorton.RowStep
