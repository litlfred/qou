/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Ordered-Field Coherent Overlap Decay (`overlapFromCos`)

Pure strict-linear-ordered-field skeleton of spin-coherent overlap decay (`qou-dk7p`): given any
base overlap amplitude `c : K` satisfying the rational Padé bound `c² ≤ 1 / (1 + γ²/4)`, the
`2n`-th power `overlapFromCos n c = c^(2n)` satisfies `(1 + γ²/4)^(-n)` and `1 / (1 + n γ²/4)`
locality bounds with zero trigonometric or real-completion imports. The `Real.cos` specialization
lives in `QOU/Transcendental/MathlibExt/EDCoherentLocalityReal.lean`.

TODO upstream: `Mathlib.Algebra.Order.Ring.Pow` — Bernoulli rational-decay helper.
-/

set_option autoImplicit false

namespace QOU.Archimedean.EDCoherentLocality

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Algebraic spin-coherent overlap `c ^ (2 * n)` from a single-half-step amplitude `c`. -/
def overlapFromCos (n : ℕ) (c : K) : K := c ^ (2 * n)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Coincidence normalisation `overlapFromCos n 1 = 1`. -/
@[simp] theorem overlapFromCos_one (n : ℕ) : overlapFromCos n (1 : K) = 1 := by
  simp [overlapFromCos]

/-- Nonnegativity of `c ^ (2 * n)` over any strict linear ordered field. -/
theorem overlapFromCos_nonneg (n : ℕ) (c : K) : 0 ≤ overlapFromCos n c := by
  unfold overlapFromCos; rw [pow_mul]; exact pow_nonneg (sq_nonneg c) n

/-- Rational power decay from a single-step quadratic bound `c² ≤ 1 / (1 + γ²/4)`. -/
theorem overlapFromCos_le (n : ℕ) {c γ : K} (hc : c ^ 2 ≤ 1 / (1 + γ ^ 2 / 4)) :
    overlapFromCos n c ≤ (1 / (1 + γ ^ 2 / 4)) ^ n := by
  unfold overlapFromCos
  rw [pow_mul]
  exact pow_le_pow_left₀ (sq_nonneg c) hc n

/-- Nonnegative Bernoulli inequality `1 + n · a ≤ (1 + a) ^ n` over any strict linear ordered field. -/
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

/-- Explicit rational locality radius `overlapFromCos n c ≤ 1 / (1 + n · γ²/4)` via Bernoulli. -/
theorem overlapFromCos_le_inv (n : ℕ) {c γ : K} (hc : c ^ 2 ≤ 1 / (1 + γ ^ 2 / 4)) :
    overlapFromCos n c ≤ 1 / (1 + (n : K) * (γ ^ 2 / 4)) := by
  have h := overlapFromCos_le n hc
  have ha : 0 ≤ γ ^ 2 / 4 := by positivity
  have hb : 1 + (n : K) * (γ ^ 2 / 4) ≤ (1 + γ ^ 2 / 4) ^ n :=
    one_add_nat_mul_le_pow ha n
  have hpos : 0 < 1 + (n : K) * (γ ^ 2 / 4) := by positivity
  calc overlapFromCos n c ≤ (1 / (1 + γ ^ 2 / 4)) ^ n := h
    _ = 1 / (1 + γ ^ 2 / 4) ^ n := by rw [div_pow, one_pow]
    _ ≤ 1 / (1 + (n : K) * (γ ^ 2 / 4)) := one_div_le_one_div_of_le hpos hb

end OrderedField

end QOU.Archimedean.EDCoherentLocality
