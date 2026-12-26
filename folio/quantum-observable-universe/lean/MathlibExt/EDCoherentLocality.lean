/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Coherent Overlap Decay over an Ordered Ring (`overlapFromCos`)

Strictly ordered commutative ring skeleton of spin-coherent overlap decay (`qou-dk7p`): given any
base overlap amplitude `c : K` satisfying the Padé bound `c² (1 + a) ≤ 1` with `a ≥ 0` (for the
cosine, `a = γ²/4`), the `2n`-th power `overlapFromCos n c = c^(2n)` satisfies the locality bounds
`c^(2n) (1 + a)ⁿ ≤ 1` and `c^(2n) (1 + n a) ≤ 1`, stated without fractions, with zero trigonometric or real-completion imports. The `Real.cos` specialization
lives in `QOU/Transcendental/MathlibExt/EDCoherentLocalityReal.lean`.

TODO upstream: `Mathlib.Algebra.Order.Ring.Pow` — Bernoulli rational-decay helper.
-/

set_option autoImplicit false

namespace EDCoherentLocality

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Algebraic spin-coherent overlap `c ^ (2 * n)` from a single-half-step amplitude `c`. -/
def overlapFromCos (n : ℕ) (c : K) : K := c ^ (2 * n)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Coincidence normalisation `overlapFromCos n 1 = 1`. -/
@[simp] theorem overlapFromCos_one (n : ℕ) : overlapFromCos n (1 : K) = 1 := by
  simp [overlapFromCos]

/-- Nonnegativity of `c ^ (2 * n)` over any strict linear ordered commutative ring. -/
theorem overlapFromCos_nonneg (n : ℕ) (c : K) : 0 ≤ overlapFromCos n c := by
  unfold overlapFromCos; rw [pow_mul]; exact pow_nonneg (sq_nonneg c) n

/-- Power decay from a single-step quadratic bound: `c² (1 + a) ≤ 1` gives
`c^(2n) (1 + a)ⁿ ≤ 1`. -/
theorem overlapFromCos_mul_pow_le (n : ℕ) {c a : K} (ha : 0 ≤ a) (hc : c ^ 2 * (1 + a) ≤ 1) :
    overlapFromCos n c * (1 + a) ^ n ≤ 1 := by
  rw [overlapFromCos, pow_mul, ← mul_pow]
  exact pow_le_one₀ (mul_nonneg (sq_nonneg c) (by linarith)) hc

/-- Nonnegative Bernoulli inequality `1 + n · a ≤ (1 + a) ^ n` over any strict linear ordered commutative ring. -/
theorem one_add_nat_mul_le_pow {a : K} (ha : 0 ≤ a) (n : ℕ) :
    1 + (n : K) * a ≤ (1 + a) ^ n := by
  induction n with
  | zero => simp
  | succ k ih =>
    have h1 : 0 ≤ 1 + a := by linarith
    have hstep := mul_le_mul_of_nonneg_right ih h1
    have hnn : 0 ≤ (k : K) * a ^ 2 := by positivity
    have hexp : (1 + (k : K) * a) * (1 + a) = 1 + ((k : K) + 1) * a + (k : K) * a ^ 2 := by ring
    rw [pow_succ, Nat.cast_add, Nat.cast_one]
    linarith

/-- Explicit locality radius `c^(2n) (1 + n a) ≤ 1` via Bernoulli. -/
theorem overlapFromCos_mul_le (n : ℕ) {c a : K} (ha : 0 ≤ a) (hc : c ^ 2 * (1 + a) ≤ 1) :
    overlapFromCos n c * (1 + n * a) ≤ 1 :=
  (mul_le_mul_of_nonneg_left (one_add_nat_mul_le_pow ha n) (overlapFromCos_nonneg n c)).trans
    (overlapFromCos_mul_pow_le n ha hc)

end OrderedRing

end EDCoherentLocality
