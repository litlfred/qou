/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Star.SelfAdjoint
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two leads for the muon law: multiplets, and phases in unitary representations

**Multiplets.** Let the undressed muon be a multiplet instead of a singlet. If a multiplet of dimension `a` is removed from its dressing in degree
`d`, then in degree `d + k` at least a multiplet of dimension `a + k` is removed. With `p = q⁻¹` and `ħ = 1 − p`:

* `count_mul_sq`: `ħ² · Σ_{k<n} (a + k) p^k = a ħ + p − p^n ((a + n) ħ + p)`;
* `rows_sum`: the Clebsch–Gordan rows of a free dressing of a multiplet of dimension `j + 1` add up to `j + 1` times the singlet count;
* `removed_ge`: what is removed, times `ħ²`, is at least `p^(d+1)` up to a remainder that dies out with `n`.

**Phases.** Let the braid generators act by self-adjoint operators. Then `σ₀σ₁σ₀` is self-adjoint (`electron_selfAdjoint`), and `σ₀^(2m) σ₁⁻¹` is
conjugate to a self-adjoint element (`even_power_conj_selfAdjoint`). So neither has an eigenvalue with a phase.

No measured value enters.
-/

namespace QOU.MassTheory.MuonMultipletDressing

open Finset

section Count

variable {R : Type*} [CommRing R]

/-- The weighted count of a row of multiplets of dimensions `a, a + 1, …`. -/
theorem count_mul_sq (p a : R) (n : ℕ) :
    (1 - p) ^ 2 * ∑ k ∈ range n, (a + k) * p ^ k = a * (1 - p) + p - p ^ n * ((a + n) * (1 - p) + p) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

/-- The rows of a free dressing add up: `Σ_{i ≤ j} p^i ((j − i + 1) ħ + p) = j + 1`. The sum is written from the last row. -/
theorem rows_sum (p : R) (rows : ℕ → R) (h0 : rows 0 = (1 - p) + p)
    (hs : ∀ j : ℕ, rows (j + 1) = ((j : R) + 2) * (1 - p) + p + p * rows j) (j : ℕ) : rows j = j + 1 := by
  induction j with
  | zero => rw [h0]; push_cast; ring
  | succ j ih => rw [hs, ih]; push_cast; ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- Removing a multiplet of dimension `a ≥ 1` in degree `d` costs at least `p^(d+1)`, up to a remainder. -/
theorem removed_ge {p a : R} (hp : 0 ≤ p) (hp1 : p ≤ 1) (ha : 1 ≤ a) (d n : ℕ) :
    p ^ (d + 1) - p ^ (d + n) * ((a + n) * (1 - p) + p) ≤ (1 - p) ^ 2 * ∑ k ∈ range n, (a + k) * p ^ (d + k) := by
  have h : (1 - p) ^ 2 * ∑ k ∈ range n, (a + k) * p ^ (d + k)
      = p ^ d * (a * (1 - p) + p - p ^ n * ((a + n) * (1 - p) + p)) := by
    rw [← count_mul_sq, mul_left_comm, Finset.mul_sum (range n) _ (p ^ d)]
    congr 1
    refine sum_congr rfl fun k _ => ?_
    ring
  have h1 : 0 ≤ p ^ d * (a * (1 - p)) := mul_nonneg (pow_nonneg hp d) (mul_nonneg (by linarith) (by linarith))
  rw [h]
  linear_combination h1

end Count

section Phase

variable {S : Type*} [Ring S] [StarRing S]

/-- The electron word is self-adjoint when the generators are. -/
theorem electron_selfAdjoint {a b : S} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) : IsSelfAdjoint (a * b * a) := by
  rw [isSelfAdjoint_iff, star_mul, star_mul, ha.star_eq, hb.star_eq, mul_assoc]

/-- The word `a^(2m) b`, with `x` the inverse of `a^m`, is conjugate to a self-adjoint element. The muon is `m = 2` and the tau is `m = 3`, with `b` the
image of `σ₁⁻¹`. -/
theorem even_power_conj_selfAdjoint {a b x : S} (ha : IsSelfAdjoint a) (hb : IsSelfAdjoint b) (m : ℕ) (hx : x * a ^ m = 1) :
    x * (a ^ (2 * m) * b) * a ^ m = a ^ m * b * a ^ m ∧ IsSelfAdjoint (a ^ m * b * a ^ m) := by
  refine ⟨?_, electron_selfAdjoint (ha.pow m) hb⟩
  rw [two_mul, pow_add, mul_assoc (a ^ m), ← mul_assoc x, hx, one_mul]

end Phase

end QOU.MassTheory.MuonMultipletDressing
