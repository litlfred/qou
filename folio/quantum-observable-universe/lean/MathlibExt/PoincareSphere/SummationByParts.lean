/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Summation by parts, twice, for a periodic sequence

Let `C` have period `K` and `∑_{n < K} C n = 0`. Its partial sums `P n = ∑_{j < n} C j` have period `K`,
and if `K m = ∑_{j < K} P (j + 1)` then `Q n = ∑_{j < n} (P (j + 1) - m)` has period `K` too. For every
sequence `φ`

`∑_{n < M} C n φ n = m (φ 0 - φ M) + P M φ M + Q M δ M + ∑_{n < M} Q (n + 1) (δ n - δ (n + 1))`,

with `δ n = φ n - φ (n + 1)`. The number `K m` is `-∑_{n < K} n C n`.
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Finset

variable {R : Type*} [CommRing R]

/-- Summation by parts. -/
theorem sum_mul_by_parts (C φ : ℕ → R) (M : ℕ) :
    ∑ n ∈ range M, C n * φ n = (∑ j ∈ range M, C j) * φ M
      + ∑ n ∈ range M, (∑ j ∈ range (n + 1), C j) * (φ n - φ (n + 1)) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun n => (∑ j ∈ range (n + 1), C j) * _),
      sum_range_succ C]
    ring

/-- Summation by parts twice, with the mean value `m` of the partial sums split off. -/
theorem sum_mul_by_parts_twice (C φ : ℕ → R) (m : R) (M : ℕ) :
    ∑ n ∈ range M, C n * φ n = m * (φ 0 - φ M) + (∑ j ∈ range M, C j) * φ M
      + (∑ i ∈ range M, ((∑ j ∈ range (i + 1), C j) - m)) * (φ M - φ (M + 1))
      + ∑ n ∈ range M, (∑ i ∈ range (n + 1), ((∑ j ∈ range (i + 1), C j) - m)) *
        (φ n - φ (n + 1) - (φ (n + 1) - φ (n + 1 + 1))) := by
  have h1 := sum_mul_by_parts (fun i => (∑ j ∈ range (i + 1), C j) - m)
    (fun n => φ n - φ (n + 1)) M
  have h2 : ∑ n ∈ range M, (φ n - φ (n + 1)) = φ 0 - φ M := sum_range_sub' φ M
  simp only [sub_mul, sum_sub_distrib (f := fun n => (∑ j ∈ range (n + 1), C j) * (φ n - φ (n + 1))),
    ← mul_sum, h2] at h1
  rw [sum_mul_by_parts C φ M]
  linear_combination h1

/-- The sums `∑_{j < n} f j` of a function with period `K` and sum `0` have period `K`. -/
theorem sum_range_add_period {f : ℕ → R} {K : ℕ} (hf : ∀ n, f (n + K) = f n)
    (h0 : ∑ j ∈ range K, f j = 0) (n : ℕ) : ∑ j ∈ range (n + K), f j = ∑ j ∈ range n, f j := by
  rw [add_comm, sum_range_add, h0, zero_add]
  exact sum_congr rfl fun j _ => by rw [add_comm, hf]

/-- `∑_{i < K} ∑_{j ≤ i} C j = -∑_{n < K} n C n` when `∑_{n < K} C n = 0`. -/
theorem sum_partial_sums {C : ℕ → R} {K : ℕ} (h0 : ∑ j ∈ range K, C j = 0) :
    ∑ i ∈ range K, ∑ j ∈ range (i + 1), C j = -∑ n ∈ range K, (n : R) * C n := by
  have h : ∀ M : ℕ, ∑ i ∈ range M, ∑ j ∈ range (i + 1), C j
      = M * ∑ j ∈ range M, C j - ∑ n ∈ range M, (n : R) * C n := by
    intro M
    induction M with
    | zero => simp
    | succ M ih =>
      rw [sum_range_succ, ih, sum_range_succ C, sum_range_succ fun n : ℕ => (n : R) * C n]
      push_cast; ring
  rw [h, h0, mul_zero, zero_sub]

end MathlibExt.PoincareSphere
