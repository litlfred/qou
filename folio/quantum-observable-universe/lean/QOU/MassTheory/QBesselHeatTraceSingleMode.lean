/-
Copyright (c) 2026 litlfred. All rights reserved.

# When a Hahn–Exton q-Bessel series is one heat mode

`prop:q-beta-c-k-recursion-from-habiro-q-difference` writes the fibre object as the
Hecke heat trace `Σ_λ d_λ exp_q(−μ_λ t)` and takes "it is a Hahn–Exton q-Bessel
function" as a hypothesis. A single heat mode `exp_q(−μ t)` (symmetric q-integers)
has coefficients `(−μ)^k / [k]_q!`, i.e. `c_k · [k]_q!` is geometric.

With `a = q^{ν+1}` the Hahn–Exton coefficient ratio is `qbesselRatio q a k`
(`MathlibExt.QBesselContiguityRecurrence`). This file proves, over any field:

* `ratio_mul_symQInt_neg_q`: at `a = −q` (that is `q^ν = −1`),
  `qbesselRatio q (−q) k · [k+1]_q = −1 / (1 − q²)` for every `k`, so the series is
  ONE symmetric q-exponential mode (`singleMode_closed_form`).
* `eq_neg_q_of_const_ratio`: conversely, if the rescaled ratio takes the same value
  at `k = 0` and `k = 1`, then `a = −q`.

So at fixed `n` (finitely many modes) the heat trace is Hahn–Exton only in this
one-mode case; a genuine q-Bessel needs infinitely many modes (the E_q(2) contraction
of Koelink 1994). That a sum of `≥ 2` modes is never Hahn–Exton is checked exactly in
an exact finite-field recursion probe (issue #11064) up to order 30, not proved here.

Generic `[Field K]`; no archimedean input.
-/
import MathlibExt.QBesselContiguityRecurrence
import Mathlib.Tactic.FieldSimp

namespace QOU.MassTheory.QBesselHeatTraceSingleMode

open QOU.QBeta

variable {K : Type*} [Field K]

/-- Symmetric q-integer `[n]_q = (q^n − q^{−n}) / (q − q^{−1})`. -/
noncomputable def symQInt (q : K) (n : ℕ) : K := (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹)

/-- Cleared form of the symmetric q-integer:
`[n]_q · q^n (q² − 1) = q (q^{2n} − 1)`, valid whenever `q − q⁻¹ ≠ 0`. -/
theorem symQInt_mul_clear (q : K) (hq : q ≠ 0) (hqq : q - q⁻¹ ≠ 0) (n : ℕ) :
    symQInt q n * (q ^ n * (q ^ 2 - 1)) = q * (q ^ (2 * n) - 1) := by
  have hx : q ^ n ≠ 0 := pow_ne_zero _ hq
  have e1 : (q ^ n)⁻¹ * q ^ n = 1 := inv_mul_cancel₀ hx
  have e2 : q⁻¹ * q = 1 := inv_mul_cancel₀ hq
  unfold symQInt
  rw [div_mul_eq_mul_div, div_eq_iff hqq]
  linear_combination (-(q ^ 2 - 1)) * e1 + (q ^ (2 * n) - 1) * e2

/-- `q − q⁻¹ ≠ 0` follows from `1 − q² ≠ 0` (and `q ≠ 0`). -/
theorem sub_inv_ne_zero (q : K) (hq : q ≠ 0) (hq2 : 1 - q ^ 2 ≠ 0) : q - q⁻¹ ≠ 0 := by
  intro h
  apply hq2
  have e : q⁻¹ * q = 1 := inv_mul_cancel₀ hq
  linear_combination (-q) * h - e

/-- At `a = −q` the Hahn–Exton ratio times `[k+1]_q` is the constant `−1/(1−q²)`. -/
theorem ratio_mul_symQInt_neg_q (q : K) (hq : q ≠ 0) (hq2 : 1 - q ^ 2 ≠ 0)
    (hk : ∀ k : ℕ, 1 - q ^ (2 * (k + 1)) ≠ 0) (k : ℕ) :
    qbesselRatio q (-q) k * symQInt q (k + 1) = -1 / (1 - q ^ 2) := by
  have hqq : q - q⁻¹ ≠ 0 := sub_inv_ne_zero q hq hq2
  have hq21 : q ^ 2 - 1 ≠ 0 := fun h => hq2 (by linear_combination -h)
  have hden : (1 - q ^ (k + 1)) * (1 - -q * q ^ k) ≠ 0 := by
    have : (1 - q ^ (k + 1)) * (1 - -q * q ^ k) = 1 - q ^ (2 * (k + 1)) := by ring
    rw [this]; exact hk k
  have hS : symQInt q (k + 1) = q * (q ^ (2 * (k + 1)) - 1) / (q ^ (k + 1) * (q ^ 2 - 1)) :=
    eq_div_of_mul_eq (mul_ne_zero (pow_ne_zero _ hq) hq21)
      (symQInt_mul_clear q hq hqq (k + 1))
  unfold qbesselRatio
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv, hS, div_mul_div_comm,
    div_eq_div_iff (mul_ne_zero hden (mul_ne_zero (pow_ne_zero _ hq) hq21)) hq2]
  ring

/-- One heat mode: under the Hahn–Exton recurrence at `a = −q`, the sequence
`c_k · [k]_q!` is geometric with ratio `−1/(1−q²)`. Stated on the rescaled sequence
`e k = c k * ∏_{j<k} [j+1]_q`. -/
theorem singleMode_closed_form (q : K) (hq : q ≠ 0) (hq2 : 1 - q ^ 2 ≠ 0)
    (hk : ∀ k : ℕ, 1 - q ^ (2 * (k + 1)) ≠ 0) (c : ℕ → K)
    (hrec : ∀ k, c (k + 1) = qbesselRatio q (-q) k * c k) (k : ℕ) :
    c k * ∏ j ∈ Finset.range k, symQInt q (j + 1) = c 0 * (-1 / (1 - q ^ 2)) ^ k := by
  induction k with
  | zero => simp
  | succ n ih =>
    have hr := ratio_mul_symQInt_neg_q q hq hq2 hk n
    rw [Finset.prod_range_succ, hrec n, pow_succ]
    linear_combination (qbesselRatio q (-q) n * symQInt q (n + 1)) * ih
      + (c 0 * (-1 / (1 - q ^ 2)) ^ n) * hr

/-- Converse at the first two steps: a constant rescaled ratio forces `a = −q`.

Clearing denominators, `ratio₀·[1]_q = ratio₁·[2]_q` is
`(1 − q²)(1 − a q) = (1 + q²)(1 − q)(1 − a)`, and the difference of the two sides is
`(1 − q)² (a + q)`; the cleared equation actually carries the further nonzero factor
`q³ (q² − 1)²`. -/
theorem eq_neg_q_of_const_ratio (q a : K) (hq : q ≠ 0) (hqq : q - q⁻¹ ≠ 0)
    (h1q : 1 - q ≠ 0) (h1q2 : 1 - q ^ 2 ≠ 0) (ha0 : 1 - a ≠ 0) (ha1 : 1 - a * q ≠ 0)
    (h : qbesselRatio q a 0 * symQInt q 1 = qbesselRatio q a 1 * symQInt q 2) :
    a = -q := by
  have hq21 : q ^ 2 - 1 ≠ 0 := fun h => h1q2 (by linear_combination -h)
  have hS : ∀ n : ℕ, symQInt q n = q * (q ^ (2 * n) - 1) / (q ^ n * (q ^ 2 - 1)) :=
    fun n => eq_div_of_mul_eq (mul_ne_zero (pow_ne_zero _ hq) hq21)
      (symQInt_mul_clear q hq hqq n)
  have hD0 : (1 - q ^ (0 + 1)) * (1 - a * q ^ 0) ≠ 0 := by
    simpa using mul_ne_zero h1q ha0
  have hD1 : (1 - q ^ (1 + 1)) * (1 - a * q ^ 1) ≠ 0 := by
    simpa using mul_ne_zero h1q2 ha1
  unfold qbesselRatio at h
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  rw [hS 1, hS 2, div_mul_div_comm, div_mul_div_comm,
    div_eq_div_iff (mul_ne_zero hD0 (mul_ne_zero (pow_ne_zero _ hq) hq21))
      (mul_ne_zero hD1 (mul_ne_zero (pow_ne_zero _ hq) hq21))] at h
  have key : (q ^ 3 * (q ^ 2 - 1) ^ 2 * (1 - q) ^ 2) * (a + q) = 0 := by
    linear_combination (-1 : K) * h
  have hc : q ^ 3 * (q ^ 2 - 1) ^ 2 * (1 - q) ^ 2 ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero _ hq) (pow_ne_zero _ hq21)) (pow_ne_zero _ h1q)
  have := (mul_eq_zero.mp key).resolve_left hc
  linear_combination this

end QOU.MassTheory.QBesselHeatTraceSingleMode
