/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.GeomSum
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Algebraic bounds for a product ladder `∏ (1 + a_k)` (bean `qou-ew5q`)

The algebraic half of `QOU.Transcendental.QBeta.ProductTailExpDecay`, over any strictly ordered
commutative ring: the partial products are bounded by `∏ (1 + |a_k|)`, consecutive partial
products differ by `|P_N| · |a_N|`, and `(1 - r) Σ_{k<N} r^k ≤ 1` for `0 ≤ r`.

-- Ref: [leitner2026] nuclear-interactions, conj:archimedean-remainder-exponential-decay
-/

namespace QOU.Core.ProductLadderBounds

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The `N`-th partial product of the ladder `∏ (1 + a_k)`. -/
def partialProd (a : ℕ → R) (N : ℕ) : R := ∏ k ∈ range N, (1 + a k)

/-- `(1 - r) Σ_{k<N} r^k ≤ 1` for `0 ≤ r` (standard). -/
theorem geom_sum_mul_le (r : R) (hr0 : 0 ≤ r) (N : ℕ) :
    (1 - r) * ∑ k ∈ range N, r ^ k ≤ 1 := by
  rw [mul_neg_geom_sum]
  have := pow_nonneg hr0 N
  linarith

/-- `|∏_{k<N} (1 + a_k)| ≤ ∏_{k<N} (1 + |a_k|)` (standard). -/
theorem abs_partialProd_le (a : ℕ → R) (N : ℕ) :
    |partialProd a N| ≤ ∏ k ∈ range N, (1 + |a k|) := by
  unfold partialProd
  rw [Finset.abs_prod]
  apply Finset.prod_le_prod (fun k _ => abs_nonneg _)
  intro k _
  calc |1 + a k| ≤ |1| + |a k| := abs_add_le _ _
    _ = 1 + |a k| := by rw [abs_one]

/-- `|P_N - P_{N+1}| = |P_N| · |a_N|` (standard). -/
theorem abs_partialProd_sub_succ (a : ℕ → R) (N : ℕ) :
    |partialProd a N - partialProd a (N + 1)| = |partialProd a N| * |a N| := by
  have e : partialProd a N - partialProd a (N + 1) = -(partialProd a N * a N) := by
    unfold partialProd; rw [Finset.prod_range_succ]; ring
  rw [e, abs_neg, abs_mul]

end QOU.Core.ProductLadderBounds
