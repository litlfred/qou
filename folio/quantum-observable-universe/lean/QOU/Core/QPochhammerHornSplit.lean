/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The horn split of the slot's `q`-Pochhammer, over an ordered field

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

Consequences, all in any ordered field (no `ℝ`, no limits):

* `slotCoeff_sandwich`: `p^{n²} / ((1 − p²)ⁿ n!) ≤ e_n ≤ p^{n²−Σ_{i<n} i} / ((1 − p²)ⁿ n!)`.
  The upper exponent is `n(n+1)/2`. The bulk only lowers `e_n`.
* `slotCoeff_succ`, `slotRatio_succ_le`: `e_{n+1} = e_n · r_n` with `r_n = p^{2n+1}/(1 − p^{2n+2})`
  antitone in `n`.
* `slot_tail_le`: **certified truncation**. For `x ≥ 0`, if `ρ = x·r_{N+1} < 1`, every finite piece
  of the tail obeys `Σ_{m<M} e_{N+1+m} x^{N+1+m} ≤ e_{N+1} x^{N+1} / (1 − ρ)`. This is the
  stopping rule of the production evaluator (`slot_e_minus_one_mpf`), stated without `ε–δ`.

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

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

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

/-- The slot's Euler divided power `e_n = p^{n²} / ∏_{i=1}^{n} (1 − p^{2i})`. -/
def slotCoeff (p : K) (n : ℕ) : K := p ^ (n ^ 2) / qPochSelf (p ^ 2) n

/-- `(1 − p²)ⁿ > 0` and `[n]_{p²}! > 0`, so the denominators are positive. -/
theorem qPochSelf_sq_pos {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    0 < qPochSelf (p ^ 2) n := by
  unfold qPochSelf
  apply prod_pos
  intro i _
  have : (p ^ 2) ^ (i + 1) < 1 :=
    pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero i)
  linarith

/-- **Horn sandwich for the slot coefficients.** For `0 ≤ p < 1`,

    p^{n²} / ((1 − p²)ⁿ n!)  ≤  e_n  ≤  p^{n²} / ((1 − p²)ⁿ n! p^{Σ_{i<n} i}).

The area `1/((1 − p²)ⁿ n!)` is the classical divided power; the bulk `∏ [i]_{p²}/i` lies in
`[p^{Σ i}, 1]`. -/
theorem slotCoeff_sandwich {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    p ^ (n ^ 2) / ((1 - p ^ 2) ^ n * (n.factorial : K)) ≤ slotCoeff p n ∧
      slotCoeff p n ≤
        p ^ (n ^ 2) / ((1 - p ^ 2) ^ n * ((n.factorial : K) * p ^ (∑ i ∈ range n, i))) := by
  have hpp : 0 < 1 - p ^ 2 := by nlinarith
  have hc : 0 < (1 - p ^ 2) ^ n := pow_pos hpp n
  have hden := qPochSelf_sq_pos hp0 hp1 n
  unfold slotCoeff
  rw [qPochSelf_eq] at hden ⊢
  have hnum : 0 ≤ p ^ (n ^ 2) := pow_nonneg hp0 _
  constructor
  · apply div_le_div_of_nonneg_left hnum hden
    exact mul_le_mul_of_nonneg_left (qFact_le_factorial hp0 hp1.le n) hc.le
  · rcases hp0.lt_or_eq with hpos | hzero
    · apply div_le_div_of_nonneg_left hnum
      · exact mul_pos hc (mul_pos (Nat.cast_pos.mpr (Nat.factorial_pos n)) (pow_pos hpos _))
      · exact mul_le_mul_of_nonneg_left (factorial_mul_pow_le_qFact hp0 n) hc.le
    · subst hzero
      rcases Nat.eq_zero_or_pos n with rfl | hn
      · simp [qFact]
      · have : (0 : K) ^ (n ^ 2) = 0 := zero_pow (by positivity)
        simp [this]

/-- The ratio `r_n = e_{n+1}/e_n = p^{2n+1} / (1 − p^{2n+2})`. -/
def slotRatio (p : K) (n : ℕ) : K := p ^ (2 * n + 1) / (1 - (p ^ 2) ^ (n + 1))

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `e_{n+1} = e_n · r_n` (Euler's recurrence `(1 − p^{2n+2}) e_{n+1} = p^{2n+1} e_n`). -/
theorem slotCoeff_succ (p : K) (n : ℕ) :
    slotCoeff p (n + 1) = slotCoeff p n * slotRatio p n := by
  unfold slotCoeff slotRatio qPochSelf
  rw [prod_range_succ, div_mul_div_comm, ← pow_add]
  congr 2
  ring

/-- The ratio is antitone: `r_{n+1} ≤ r_n` for `0 ≤ p < 1`. -/
theorem slotRatio_succ_le {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    slotRatio p (n + 1) ≤ slotRatio p n := by
  unfold slotRatio
  have h1 : (p ^ 2) ^ (n + 1) < 1 :=
    pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero n)
  have h2 : (p ^ 2) ^ (n + 1 + 1) < 1 :=
    pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero _)
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  have ha : p ^ (2 * (n + 1) + 1) = p ^ (2 * n + 1) * p ^ 2 := by ring
  have hb : (p ^ 2) ^ (n + 1 + 1) = (p ^ 2) ^ (n + 1) * p ^ 2 := pow_succ _ _
  rw [ha, hb]
  have hq : 0 ≤ p ^ (2 * n + 1) := pow_nonneg hp0 _
  have hs : p ^ 2 ≤ 1 := by nlinarith
  have hr : 0 ≤ (p ^ 2) ^ (n + 1) := pow_nonneg (sq_nonneg p) _
  nlinarith [mul_nonneg hq hr, mul_nonneg (mul_nonneg hq hr) (sub_nonneg.mpr hs)]

/-- `r_{n+m} ≤ r_n`. -/
theorem slotRatio_add_le {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n m : ℕ) :
    slotRatio p (n + m) ≤ slotRatio p n := by
  induction m with
  | zero => exact le_rfl
  | succ k hk => exact (slotRatio_succ_le hp0 hp1 (n + k)).trans hk

theorem slotRatio_nonneg {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    0 ≤ slotRatio p n := by
  unfold slotRatio
  have h1 : (p ^ 2) ^ (n + 1) < 1 :=
    pow_lt_one₀ (sq_nonneg p) (by nlinarith) (Nat.succ_ne_zero n)
  exact div_nonneg (pow_nonneg hp0 _) (by linarith)

theorem slotCoeff_nonneg {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    0 ≤ slotCoeff p n :=
  div_nonneg (pow_nonneg hp0 _) (qPochSelf_sq_pos hp0 hp1 n).le

/-- Geometric domination of the tail terms: `e_{N+1+m} x^{N+1+m} ≤ e_{N+1} x^{N+1} ρ^m`
with `ρ = x · r_{N+1}`. -/
theorem slot_term_le_geom {p x : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) (N m : ℕ) :
    slotCoeff p (N + 1 + m) * x ^ (N + 1 + m) ≤
      slotCoeff p (N + 1) * x ^ (N + 1) * (x * slotRatio p (N + 1)) ^ m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hr : slotRatio p (N + 1 + m) ≤ slotRatio p (N + 1) :=
      slotRatio_add_le hp0 hp1 (N + 1) m
    rw [← add_assoc, slotCoeff_succ, pow_succ x (N + 1 + m), pow_succ (x * slotRatio p (N + 1)) m]
    have he := slotCoeff_nonneg hp0 hp1 (N + 1 + m)
    have hxm := pow_nonneg hx (N + 1 + m)
    have hrn := slotRatio_nonneg hp0 hp1 (N + 1 + m)
    calc slotCoeff p (N + 1 + m) * slotRatio p (N + 1 + m) * (x ^ (N + 1 + m) * x)
        = (slotCoeff p (N + 1 + m) * x ^ (N + 1 + m)) * (x * slotRatio p (N + 1 + m)) := by ring
      _ ≤ (slotCoeff p (N + 1) * x ^ (N + 1) * (x * slotRatio p (N + 1)) ^ m) *
            (x * slotRatio p (N + 1)) := by
          apply mul_le_mul ih (mul_le_mul_of_nonneg_left hr hx)
            (mul_nonneg hx hrn)
          exact mul_nonneg (mul_nonneg (slotCoeff_nonneg hp0 hp1 _) (pow_nonneg hx _))
            (pow_nonneg (mul_nonneg hx (slotRatio_nonneg hp0 hp1 _)) _)
      _ = slotCoeff p (N + 1) * x ^ (N + 1) * ((x * slotRatio p (N + 1)) ^ m *
            (x * slotRatio p (N + 1))) := by ring

/-- **Certified truncation of the slot series.** For `0 ≤ p < 1`, `0 ≤ x`, and
`ρ = x · r_{N+1} < 1`, every finite stretch of the tail after `N` is bounded by the closed form
`e_{N+1} x^{N+1} / (1 − ρ)`, uniformly in its length `M`. -/
theorem slot_tail_le {p x : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) (N M : ℕ)
    (hρ : x * slotRatio p (N + 1) < 1) :
    ∑ m ∈ range M, slotCoeff p (N + 1 + m) * x ^ (N + 1 + m) ≤
      slotCoeff p (N + 1) * x ^ (N + 1) / (1 - x * slotRatio p (N + 1)) := by
  set ρ := x * slotRatio p (N + 1) with hρdef
  set c := slotCoeff p (N + 1) * x ^ (N + 1)
  have hc : 0 ≤ c := mul_nonneg (slotCoeff_nonneg hp0 hp1 _) (pow_nonneg hx _)
  have hρ0 : 0 ≤ ρ := mul_nonneg hx (slotRatio_nonneg hp0 hp1 _)
  have h1 : 0 < 1 - ρ := by linarith
  calc ∑ m ∈ range M, slotCoeff p (N + 1 + m) * x ^ (N + 1 + m)
      ≤ ∑ m ∈ range M, c * ρ ^ m := sum_le_sum fun m _ => slot_term_le_geom hp0 hp1 hx N m
    _ = c * ∑ m ∈ range M, ρ ^ m := by rw [mul_sum]
    _ ≤ c * (1 / (1 - ρ)) := by
        apply mul_le_mul_of_nonneg_left _ hc
        rw [le_div_iff₀ h1, mul_comm, mul_neg_geom_sum]
        have : 0 ≤ ρ ^ M := pow_nonneg hρ0 M
        linarith
    _ = c / (1 - ρ) := by rw [mul_one_div]

end Order

end QOU.Core.QPochhammerHornSplit
