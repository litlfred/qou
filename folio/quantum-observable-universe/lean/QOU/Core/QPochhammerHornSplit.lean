/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The horn split of the slot's `q`-Pochhammer, over an ordered commutative ring

The mass-tower slot is `f = h · ln E(x)` with the Euler divided powers

    E(x) = Σ_n e_n xⁿ,      e_n = p^{n²} / ∏_{i=1}^{n} (1 − p^{2i}),      p = q⁻¹

(`QOU.MTower.ColourFidelity.prod_one_sub_mul_coeff_formalExclusionPexp`, PR 11444).
This file splits the denominator the way `KashaevEndpointSplit` splits `∏ 2 sin(jπ/N)`
("Gabriel's horn"):

    ∏_{i=1}^{n} (1 − t^i) = (1 − t)ⁿ · ∏_{i=1}^{n} [i]_t,        [i]_t = Σ_{k<i} t^k,

and then each `[i]_t` against the integer `i`:

* **area**: the classical divided power `n!` (and the circle factor `(1 − t)ⁿ`);
* **volume (bulk)**: `∏ [i]_t / i`, squeezed between `p^{Σ i}` and `1` when `t = p²`,
  `0 ≤ p ≤ 1` (`nat_mul_pow_le_qint_sq`: AM–GM on the palindromic sum; `qint_sq_le_nat`).

Consequence, in any ordered commutative ring (no division, no `ℝ`, no limits):

* `qPochSelf_sq_sandwich`: `(1 − p²)ⁿ n! p^{Σ_{i<n} i} ≤ (p²;p²)_n ≤ (1 − p²)ⁿ n!` for `0 ≤ p ≤ 1`.

The quotient forms (the sandwich for `e_n`, the ratio `r_n`, the certified tail) divide, so they
live with the real evaluation in `QOU/Transcendental/MassTheory/SlotCoeffBounds.lean`.

The real-`q` reading of the bulk (`[j]_{p²}/j = p^{j−1} · sinhc(sj)/sinhc(s)`, `p = e^{−s}`,
the `sinh` analogue of `sin = x · sinc`) is in
`QOU/Transcendental/MassTheory/SlotSinhHornSplit.lean`.

-- Ref: [andrews1976] G. E. Andrews, *The Theory of Partitions*, Cor. 2.2 (Euler's identity).
-- Ref: [leitner2026] QOU/Transcendental/BraidKnotOctonion/KashaevEndpointSplit.lean (the horn split at roots of unity).
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerHornSplit

open Finset

section Ring

variable {K : Type*} [CommRing K]

/-- The `q`-integer `[j]_t = 1 + t + ⋯ + t^{j−1}`. -/
def qint (t : K) (j : ℕ) : K := ∑ i ∈ range j, t ^ i

/-- `1 − t^j = (1 − t) · [j]_t`. -/
theorem one_sub_pow_eq_mul_qint (t : K) (j : ℕ) : 1 - t ^ j = (1 - t) * qint t j := by
  unfold qint
  rw [mul_neg_geom_sum]

/-- The `q`-Pochhammer `(t; t)_n = ∏_{i=1}^{n} (1 − t^i)`. -/
def qPochSelf (t : K) (n : ℕ) : K := ∏ i ∈ range n, (1 - t ^ (i + 1))

/-- The `q`-factorial `[n]_t! = ∏_{i=1}^{n} [i]_t`. -/
def qFact (t : K) (n : ℕ) : K := ∏ i ∈ range n, qint t (i + 1)

/-- **Horn split, ring form.** `(t; t)_n = (1 − t)ⁿ · [n]_t!`. -/
theorem qPochSelf_eq (t : K) (n : ℕ) : qPochSelf t n = (1 - t) ^ n * qFact t n := by
  unfold qPochSelf qFact
  simp_rw [one_sub_pow_eq_mul_qint]
  rw [prod_mul_distrib, prod_const, card_range]

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `[j]_{p²} ≥ 0` for `0 ≤ p`. -/
theorem qint_sq_nonneg {p : K} (j : ℕ) : 0 ≤ qint (p ^ 2) j :=
  sum_nonneg fun i _ => pow_nonneg (sq_nonneg p) i

/-- **The bulk is at most one.** `[j]_{p²} ≤ j` for `0 ≤ p ≤ 1`. -/
theorem qint_sq_le_nat {p : K} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (j : ℕ) :
    qint (p ^ 2) j ≤ (j : K) := by
  unfold qint
  calc ∑ i ∈ range j, (p ^ 2) ^ i ≤ ∑ _i ∈ range j, (1 : K) :=
        sum_le_sum fun i _ => pow_le_one₀ (sq_nonneg p) (pow_le_one₀ hp0 hp1)
    _ = j := by simp

/-- **The bulk is at least `p^{j−1}` (AM–GM on the palindrome).**
`j · p^{j−1} ≤ [j]_{p²}` for `0 ≤ p`: pair `p^{2i}` with `p^{2(j−1−i)}`, whose mean is at least
their geometric mean `p^{j−1}`. This is the algebraic form of `sinh y ≥ y`. -/
theorem nat_mul_pow_le_qint_sq {p : K} (j : ℕ) :
    (j : K) * p ^ (j - 1) ≤ qint (p ^ 2) j := by
  have key : ∀ i ∈ range j,
      2 * p ^ (j - 1) ≤ (p ^ 2) ^ i + (p ^ 2) ^ (j - 1 - i) := by
    intro i hi
    have hi' : i ≤ j - 1 := by
      have := mem_range.mp hi
      omega
    have e : p ^ (j - 1) = p ^ i * p ^ (j - 1 - i) := by
      rw [← pow_add]
      congr 1
      omega
    rw [e, pow_right_comm p 2 i, pow_right_comm p 2 (j - 1 - i)]
    nlinarith [sq_nonneg (p ^ i - p ^ (j - 1 - i))]
  have hsum := sum_le_sum key
  rw [sum_add_distrib, sum_range_reflect (fun i => (p ^ 2) ^ i) j, sum_const, card_range,
    nsmul_eq_mul] at hsum
  unfold qint
  nlinarith [hsum]

/-- Lower squeeze of the `q`-factorial: `n! · p^{Σ_{i<n} i} ≤ [n]_{p²}!` for `0 ≤ p`. -/
theorem factorial_mul_pow_le_qFact {p : K} (hp0 : 0 ≤ p) (n : ℕ) :
    (n.factorial : K) * p ^ (∑ i ∈ range n, i) ≤ qFact (p ^ 2) n := by
  have h : ∏ i ∈ range n, (((i + 1 : ℕ) : K) * p ^ (i + 1 - 1)) ≤ qFact (p ^ 2) n := by
    unfold qFact
    apply prod_le_prod
    · intro i _
      exact mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hp0 _)
    · intro i _
      exact nat_mul_pow_le_qint_sq (i + 1)
  have hl : ∏ i ∈ range n, (((i + 1 : ℕ) : K) * p ^ (i + 1 - 1))
      = (n.factorial : K) * p ^ (∑ i ∈ range n, i) := by
    rw [prod_mul_distrib, prod_pow_eq_pow_sum]
    simp only [Nat.add_sub_cancel]
    rw [← Nat.cast_prod, prod_range_add_one_eq_factorial]
  rwa [hl] at h

/-- Upper squeeze of the `q`-factorial: `[n]_{p²}! ≤ n!` for `0 ≤ p ≤ 1`. -/
theorem qFact_le_factorial {p : K} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℕ) :
    qFact (p ^ 2) n ≤ (n.factorial : K) := by
  unfold qFact
  rw [← prod_range_add_one_eq_factorial, Nat.cast_prod]
  apply prod_le_prod
  · intro i _
    exact qint_sq_nonneg (i + 1)
  · intro i _
    exact qint_sq_le_nat hp0 hp1 (i + 1)

/-- `(1 − p²)ⁿ > 0` and `[n]_{p²}! > 0`, so the denominators are positive. -/
theorem qPochSelf_sq_pos {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    0 < qPochSelf (p ^ 2) n := by
  unfold qPochSelf
  apply prod_pos
  intro i _
  have : (p ^ 2) ^ (i + 1) < 1 :=
    pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero i)
  linarith

/-- **Horn sandwich for the denominator, ring form.** For `0 ≤ p ≤ 1`,

    (1 − p²)ⁿ · n! · p^{Σ_{i<n} i}  ≤  (p²; p²)_n  ≤  (1 − p²)ⁿ · n!.

Area `(1 − p²)ⁿ n!`, bulk `∏ [i]_{p²}/i ∈ [p^{Σ i}, 1]`; no division. -/
theorem qPochSelf_sq_sandwich {p : K} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℕ) :
    (1 - p ^ 2) ^ n * ((n.factorial : K) * p ^ (∑ i ∈ range n, i)) ≤ qPochSelf (p ^ 2) n ∧
      qPochSelf (p ^ 2) n ≤ (1 - p ^ 2) ^ n * (n.factorial : K) := by
  have hc : 0 ≤ (1 - p ^ 2) ^ n := pow_nonneg (by nlinarith) n
  rw [qPochSelf_eq]
  exact ⟨mul_le_mul_of_nonneg_left (factorial_mul_pow_le_qFact hp0 n) hc,
    mul_le_mul_of_nonneg_left (qFact_le_factorial hp0 hp1 n) hc⟩

end Order

end QOU.Core.QPochhammerHornSplit
