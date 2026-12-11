/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.QPochhammerHornSplit

/-!
# Slot coefficients as quotients: sandwich, ratio and certified tail

Archimedean step: T2 slotCoeff (the quotient `e_n = p^{n²}/(p²;p²)_n` is read in an ordered field).

The ring-level horn split (`QOU.Core.QPochhammerHornSplit.qPochSelf_sq_sandwich`) bounds the
denominator without division. Here the slot coefficient is the quotient

    e_n = p^{n²} / (p²; p²)_n,

and in any ordered field:

* `slotCoeff_sandwich`: `e_n (1 − p²)ⁿ n! p^{Σ_{i<n} i} ≤ p^{n²} ≤ e_n (1 − p²)ⁿ n!` (multiplied out);
* `slotCoeff_succ`, `slotRatio_succ_le`: `e_{n+1} = e_n · r_n`, `r_n = p^{2n+1}/(1 − p^{2n+2})`
  antitone in `n`;
* `slot_tail_le`: **certified truncation**. For `x ≥ 0`, if `ρ = x·r_{N+1} < 1`, every finite piece
  of the tail obeys `Σ_{m<M} e_{N+1+m} x^{N+1+m} ≤ e_{N+1} x^{N+1} / (1 − ρ)`, the stopping rule
  of the production evaluator (`slot_e_minus_one_mpf`).

-- Ref: [andrews1976] G. E. Andrews, *The Theory of Partitions*, Cor. 2.2 (Euler's identity).
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerHornSplit

open Finset

section Ring

variable {K : Type*} [CommRing K]

/-- The slot's Euler divided power `e_n = p^{n²} / ∏_{i=1}^{n} (1 − p^{2i})`, over any
commutative ring: the division is multiplication by `Ring.inverse` of the q-Pochhammer
`(p²; p²)_n` (over a field, `slotCoeff_eq_div`). -/
noncomputable def slotCoeff (p : K) (n : ℕ) : K := p ^ (n ^ 2) * Ring.inverse (qPochSelf (p ^ 2) n)

end Ring

section Order

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Over a field the slot coefficient is the quotient `p^{n²} / (p²; p²)_n`. -/
theorem slotCoeff_eq_div (p : K) (n : ℕ) : slotCoeff p n = p ^ (n ^ 2) / qPochSelf (p ^ 2) n := by
  rw [slotCoeff, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Horn sandwich for the slot coefficients**, multiplied out (no factorial is inverted).
For `0 ≤ p < 1`,

    e_n · (1 − p²)ⁿ n! p^{Σ_{i<n} i}  ≤  p^{n²}  ≤  e_n · (1 − p²)ⁿ n!.

The area `1/((1 − p²)ⁿ n!)` is the classical divided power; the bulk `∏ [i]_{p²}/i` lies in
`[p^{Σ i}, 1]`. -/
theorem slotCoeff_sandwich {p : K} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    p ^ (n ^ 2) ≤ slotCoeff p n * ((1 - p ^ 2) ^ n * (n.factorial : K)) ∧
      slotCoeff p n * ((1 - p ^ 2) ^ n * ((n.factorial : K) * p ^ (∑ i ∈ range n, i))) ≤
        p ^ (n ^ 2) := by
  have hden := qPochSelf_sq_pos hp0 hp1 n
  have hS := qPochSelf_sq_sandwich hp0 hp1.le n
  have he : 0 ≤ slotCoeff p n := by
    rw [slotCoeff_eq_div]; exact div_nonneg (pow_nonneg hp0 _) hden.le
  have hmul : slotCoeff p n * qPochSelf (p ^ 2) n = p ^ (n ^ 2) := by
    rw [slotCoeff_eq_div]
    exact div_mul_cancel₀ _ hden.ne'
  constructor
  · rw [← hmul]
    exact mul_le_mul_of_nonneg_left hS.2 he
  · rw [← hmul]
    exact mul_le_mul_of_nonneg_left hS.1 he

/-- The ratio `r_n = e_{n+1}/e_n = p^{2n+1} / (1 − p^{2n+2})`. -/
def slotRatio (p : K) (n : ℕ) : K := p ^ (2 * n + 1) / (1 - (p ^ 2) ^ (n + 1))

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `e_{n+1} = e_n · r_n` (Euler's recurrence `(1 − p^{2n+2}) e_{n+1} = p^{2n+1} e_n`). -/
theorem slotCoeff_succ (p : K) (n : ℕ) :
    slotCoeff p (n + 1) = slotCoeff p n * slotRatio p n := by
  rw [slotCoeff_eq_div, slotCoeff_eq_div]
  unfold slotRatio qPochSelf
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
  slotCoeff_eq_div p n ▸ div_nonneg (pow_nonneg hp0 _) (qPochSelf_sq_pos hp0 hp1 n).le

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
