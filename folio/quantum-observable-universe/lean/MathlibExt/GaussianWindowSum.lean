/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Discrete Symmetric Window Reindexing and Quadratic Completion of the Square

Pure algebraic combinatorics for symmetric integer windows `Finset.Icc (-W) W` and symmetric
natural-number windows `Finset.Icc (k - W) (k + W)` (`W ≤ k`) over any `AddCommMonoid`, together
with the exact algebraic completion of the square `-a x² + 2 a m x = a m² - a (x - m)²` over any
`CommRing` (`m = L/a` gives the form with linear term `2 L x`).

The analytic `ℝ` tilted-Gaussian window bounds (`sum_Icc_tilted_eq`, `abs_sum_Icc_tilted_sub_le`)
live behind the analytic boundary in `QOU.Transcendental.MathlibExt.GaussianWindowSumReal`.

TODO upstream: `Mathlib.Algebra.BigOperators.Intervals` — symmetric `ℕ`-to-`ℤ` `Finset.Icc`
shift reindexing.
-/

set_option autoImplicit false

namespace MathlibExt

/-- Membership in the symmetric integer window `[-W, W]` is boundedness of `Int.natAbs`. -/
theorem mem_Icc_neg_iff_natAbs_le (W : ℕ) (n : ℤ) :
    n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ) ↔ n.natAbs ≤ W := by
  rw [Finset.mem_Icc]
  omega

/-- Cardinality of the symmetric integer window `[-W, W]` is `2W + 1`. -/
theorem card_Icc_neg_nat (W : ℕ) :
    (Finset.Icc (-(W : ℤ)) (W : ℤ)).card = 2 * W + 1 := by
  rw [Int.card_Icc]
  omega

/-- Reindexing a symmetric `ℕ`-window `[k - W, k + W]` (`W ≤ k`) as a symmetric `ℤ`-window
`[-W, W]` in any `AddCommMonoid`. -/
theorem sum_Icc_shift_nat_to_int {M : Type*} [AddCommMonoid M] {W k : ℕ}
    (hW : W ≤ k) (F : ℕ → M) :
    ∑ j ∈ Finset.Icc (k - W) (k + W), F j
      = ∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ), F ((k : ℤ) + n).toNat := by
  refine Finset.sum_nbij' (fun j => (j : ℤ) - (k : ℤ))
    (fun n => ((k : ℤ) + n).toNat) ?_ ?_ ?_ ?_ ?_
  · intro j hj
    simp only [Finset.mem_Icc] at hj ⊢
    omega
  · intro n hn
    simp only [Finset.mem_Icc] at hn ⊢
    omega
  · intro j hj
    simp only [Finset.mem_Icc] at hj
    omega
  · intro n hn
    simp only [Finset.mem_Icc] at hn
    omega
  · intro j hj
    simp only [Finset.mem_Icc] at hj
    congr 1
    omega

/-- Algebraic completion of the square for the tilted quadratic exponent `-a x² + 2 L x` over any
field with `a ≠ 0`. -/
theorem tilted_quadratic_complete_sq {R : Type*} [CommRing R] (a m x : R) :
    -a * x ^ 2 + 2 * (a * m) * x = a * m ^ 2 - a * (x - m) ^ 2 := by
  ring

end MathlibExt
