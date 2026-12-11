/-
Copyright (c) 2026 litlfred. All rights reserved.

# When a Hahn–Exton q-Bessel series is one heat mode

`conj:q-beta-c-k-recursion-from-habiro-q-difference` writes the fibre object as the
Hecke heat trace `Σ_λ d_λ exp_q(−μ_λ t)` and takes "it is a Hahn–Exton q-Bessel
function" as a hypothesis. A single heat mode `exp_q(−μ t)` (symmetric q-integers)
has coefficients `(−μ)^k / [k]_q!`, i.e. `c_k · [k]_q!` is geometric.

With `a = q^{ν+1}` the Hahn–Exton coefficient ratio is `qbesselRatio q a k`
(`MathlibExt.QBesselContiguityRecurrence`). This file proves, over any commutative ring with
`q` a unit (units in place of nonzero denominators; equivalent over a field):

* `ratio_mul_symQInt_neg_q`: at `a = −q` (that is `q^ν = −1`),
  `qbesselRatio q (−q) k · [k+1]_q = −(1 − q²)⁻¹` for every `k`, so the series is
  ONE symmetric q-exponential mode (`singleMode_closed_form`).
* `eq_neg_q_of_const_ratio`: conversely, if the rescaled ratio takes the same value
  at `k = 0` and `k = 1`, then `a = −q`.

So at fixed `n` (finitely many modes) the heat trace is Hahn–Exton only in this
one-mode case; a genuine q-Bessel needs infinitely many modes (the E_q(2) contraction
of Koelink 1994). That a sum of `≥ 2` modes is never Hahn–Exton is checked exactly in
an exact finite-field recursion probe (issue #11064) up to order 30, not proved here.

Generic `[CommRing K]` with `q : Kˣ`; no archimedean input.
-/
import MathlibExt.QBesselContiguityRecurrence
import Mathlib.Tactic.LinearCombination

namespace QOU.MassTheory.QBesselHeatTraceSingleMode

open _root_.QBesselContiguityRecurrence
open _root_.QBesselContiguityRecurrence

variable {K : Type*} [CommRing K]

/-- Symmetric q-integer `[n]_q = (q^n − q^{−n}) (q − q^{−1})⁻¹` for a unit `q`
(`Ring.inverse`; over a field `(q^n − q^{−n}) / (q − q^{−1})`). -/
noncomputable def symQInt (q : Kˣ) (n : ℕ) : K :=
  ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * Ring.inverse ((q : K) - ↑q⁻¹)

/-- Cleared form of the symmetric q-integer:
`[n]_q · q^n (q² − 1) = q (q^{2n} − 1)`, valid whenever `q − q⁻¹` is a unit. -/
theorem symQInt_mul_clear (q : Kˣ) (hqq : IsUnit ((q : K) - ↑q⁻¹)) (n : ℕ) :
    symQInt q n * ((q : K) ^ n * ((q : K) ^ 2 - 1)) = (q : K) * ((q : K) ^ (2 * n) - 1) := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eI : ((q : K) - ↑q⁻¹) * Ring.inverse ((q : K) - ↑q⁻¹) = 1 := Ring.mul_inverse_cancel _ hqq
  have eAB : (q : K) ^ n * (↑q⁻¹ : K) ^ n = 1 := by rw [← mul_pow, e, one_pow]
  unfold symQInt
  rw [show (q : K) ^ (2 * n) = (q : K) ^ n * (q : K) ^ n by rw [← pow_add, two_mul]]
  generalize (q : K) ^ n = A at *
  generalize (↑q⁻¹ : K) ^ n = B at *
  generalize Ring.inverse ((q : K) - ↑q⁻¹) = I at *
  linear_combination (A - B) * A * (q : K) * eI + (A - B) * A * I * e - (q : K) * eAB

/-- `q − q⁻¹` is a unit when `1 − q²` is (and `q` is a unit). -/
theorem sub_inv_isUnit (q : Kˣ) (hq2 : IsUnit (1 - (q : K) ^ 2)) : IsUnit ((q : K) - ↑q⁻¹) := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have h : (q : K) - ↑q⁻¹ = -((↑q⁻¹ : K) * (1 - (q : K) ^ 2)) := by
    linear_combination (-(q : K)) * e
  rw [h]; exact (q⁻¹.isUnit.mul hq2).neg

/-- At `a = −q` the Hahn–Exton ratio times `[k+1]_q` is the constant `−(1−q²)⁻¹`. -/
theorem ratio_mul_symQInt_neg_q (q : Kˣ) (hq2 : IsUnit (1 - (q : K) ^ 2))
    (hk : ∀ k : ℕ, IsUnit (1 - (q : K) ^ (2 * (k + 1)))) (k : ℕ) :
    qbesselRatio (q : K) (-q) k * symQInt q (k + 1) = -Ring.inverse (1 - (q : K) ^ 2) := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hS := symQInt_mul_clear q (sub_inv_isUnit q hq2) (k + 1)
  have hD : (1 - (q : K) ^ (k + 1)) * (1 - -(q : K) * (q : K) ^ k) =
      1 - (q : K) ^ (2 * (k + 1)) := by ring
  have eD : (1 - (q : K) ^ (k + 1)) * (1 - -(q : K) * (q : K) ^ k) *
      Ring.inverse ((1 - (q : K) ^ (k + 1)) * (1 - -(q : K) * (q : K) ^ k)) = 1 :=
    Ring.mul_inverse_cancel _ (hD ▸ hk k)
  have e2 : (1 - (q : K) ^ 2) * Ring.inverse (1 - (q : K) ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ hq2
  unfold qbesselRatio
  rw [show (q : K) ^ (2 * (k + 1)) = ((q : K) ^ k * (q : K)) ^ 2 by ring, pow_succ] at hS
  rw [pow_succ] at eD ⊢
  clear hD hk
  generalize Ring.inverse ((1 - (q : K) ^ k * (q : K)) * (1 - -(q : K) * (q : K) ^ k)) = ID at *
  generalize Ring.inverse (1 - (q : K) ^ 2) = I2 at *
  generalize symQInt q (k + 1) = S at *
  generalize (q : K) ^ k = A at *
  generalize (↑q⁻¹ : K) = qi at *
  linear_combination ID * I2 * qi * hS
    - ID * I2 * (S * A * ((q : K) ^ 2 - 1) + (1 - A * (q : K)) * (1 - -(q : K) * A)) * e
    - I2 * eD + A * S * ID * e2

/-- One heat mode: under the Hahn–Exton recurrence at `a = −q`, the sequence
`c_k · [k]_q!` is geometric with ratio `−(1−q²)⁻¹`. Stated on the rescaled sequence
`e k = c k * ∏_{j<k} [j+1]_q`. -/
theorem singleMode_closed_form (q : Kˣ) (hq2 : IsUnit (1 - (q : K) ^ 2))
    (hk : ∀ k : ℕ, IsUnit (1 - (q : K) ^ (2 * (k + 1)))) (c : ℕ → K)
    (hrec : ∀ k, c (k + 1) = qbesselRatio (q : K) (-q) k * c k) (k : ℕ) :
    c k * ∏ j ∈ Finset.range k, symQInt q (j + 1) =
      c 0 * (-Ring.inverse (1 - (q : K) ^ 2)) ^ k := by
  induction k with
  | zero => simp
  | succ n ih =>
    have hr := ratio_mul_symQInt_neg_q q hq2 hk n
    rw [Finset.prod_range_succ, hrec n, pow_succ]
    linear_combination (qbesselRatio (q : K) (-q) n * symQInt q (n + 1)) * ih
      + (c 0 * (-Ring.inverse (1 - (q : K) ^ 2)) ^ n) * hr

/-- Converse at the first two steps: a constant rescaled ratio forces `a = −q`.

Clearing denominators, `ratio₀·[1]_q = ratio₁·[2]_q` is
`(1 − q²)(1 − a q) = (1 + q²)(1 − q)(1 − a)`, and the difference of the two sides is
`(1 − q)² (a + q)`; the cleared equation carries the further unit factor `q² (q² − 1)`. -/
theorem eq_neg_q_of_const_ratio (q : Kˣ) (a : K) (hqq : IsUnit ((q : K) - ↑q⁻¹))
    (h1q : IsUnit (1 - (q : K))) (h1q2 : IsUnit (1 - (q : K) ^ 2)) (ha0 : IsUnit (1 - a))
    (ha1 : IsUnit (1 - a * q))
    (h : qbesselRatio (q : K) a 0 * symQInt q 1 = qbesselRatio (q : K) a 1 * symQInt q 2) :
    a = -q := by
  have hS1 := symQInt_mul_clear q hqq 1
  have hS2 := symQInt_mul_clear q hqq 2
  have eD0 : (1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0) *
      Ring.inverse ((1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0)) = 1 :=
    Ring.mul_inverse_cancel _ (by simpa using h1q.mul ha0)
  have eD1 : (1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1) *
      Ring.inverse ((1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1)) = 1 :=
    Ring.mul_inverse_cancel _ (by simpa using h1q2.mul ha1)
  unfold qbesselRatio at h
  have key : (q : K) ^ 2 * ((q : K) ^ 2 - 1) * (1 - (q : K)) ^ 2 * (a + q) = 0 := by
    generalize Ring.inverse ((1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0)) = I0 at *
    generalize Ring.inverse ((1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1)) = I1 at *
    generalize symQInt q 1 = S1 at *
    generalize symQInt q 2 = S2 at *
    linear_combination (-((1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0)) *
        ((1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1)) * (q : K) ^ 2 * ((q : K) ^ 2 - 1)) * h
      - (1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1) * (q : K) * hS1
      + (q : K) * ((1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0)) * hS2
      - (1 - (q : K) ^ (1 + 1)) * (1 - a * (q : K) ^ 1) * (q : K) ^ 2 * ((q : K) ^ 2 - 1) * S1 * eD0
      + (q : K) ^ 3 * ((q : K) ^ 2 - 1) * ((1 - (q : K) ^ (0 + 1)) * (1 - a * (q : K) ^ 0)) * S2 *
        eD1
  have hq21 : IsUnit ((q : K) ^ 2 - 1) := by
    have := h1q2.neg; rwa [neg_sub] at this
  have hc : IsUnit ((q : K) ^ 2 * ((q : K) ^ 2 - 1) * (1 - (q : K)) ^ 2) :=
    ((q.isUnit.pow 2).mul hq21).mul (h1q.pow 2)
  have h0 : a + q = 0 := by
    have := congrArg (Ring.inverse ((q : K) ^ 2 * ((q : K) ^ 2 - 1) * (1 - (q : K)) ^ 2) * ·) key
    simpa only [← mul_assoc, Ring.inverse_mul_cancel _ hc, one_mul, mul_zero] using this
  linear_combination h0

end QOU.MassTheory.QBesselHeatTraceSingleMode
