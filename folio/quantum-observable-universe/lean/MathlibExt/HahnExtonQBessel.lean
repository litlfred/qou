/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.BigOperators.Fin

/-!
# The Hahn–Exton q-Bessel series over a commutative ring

Over any commutative ring `R`, with the nome `q = X` a formal variable, the Hahn–Exton
(Jackson's third) q-Bessel function of integer order `ν` has the series
`Σ_k c_k x^{2k}`, `c_k = (-1)^k q^{k(k+1)/2} / ((q;q)_k (q^{ν+1};q)_k)`
(Koornwinder–Swarttouw, Trans. AMS 333 (1992), (1.5)). The denominators have constant term `1`,
so they are units of `R⟦X⟧`: no division in `R` is needed, and the coefficients are exact.

* `qPochPS a k = ∏_{j<k} (1 - X^{a+j})`, the finite q-Pochhammer `(q^a; q)_k`.
* `hahnExtonCoeff ν k`: the coefficient `c_k`, defined by its recurrence.
* `hahnExtonCoeff_recurrence`: `(1 - q^k)(1 - q^{k+ν}) c_k = -q^k c_{k-1}`, the q-difference
  equation of the Hahn–Exton function read on coefficients (the q-analogue of Bessel's equation).
* `hahnExtonCoeff_mul_qPoch`: the closed form
  `c_k (q;q)_k (q^{ν+1};q)_k = (-1)^k q^{k(k+1)/2}`.

As `q → 1` these become the coefficients of `J_ν` up to the usual rescaling; that limit is analysis
and is not used here.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open PowerSeries

namespace PowerSeries

variable {R : Type*} [CommRing R]

/-- The finite q-Pochhammer `(q^a; q)_k = ∏_{j<k} (1 - q^{a+j})` with `q = X`. -/
noncomputable def qPochPS (a k : ℕ) : R⟦X⟧ :=
  ∏ j ∈ Finset.range k, (1 - X ^ (a + j))

theorem constantCoeff_one_sub_X_pow {n : ℕ} (hn : n ≠ 0) :
    constantCoeff (R := R) (1 - X ^ n) = 1 := by
  simp [map_sub, map_pow, constantCoeff_X, zero_pow hn]

/-- The step factor `(1 - q^k)(1 - q^{k+ν})`. -/
noncomputable def hahnExtonStep (ν k : ℕ) : R⟦X⟧ := (1 - X ^ k) * (1 - X ^ (k + ν))

theorem constantCoeff_hahnExtonStep (ν : ℕ) {k : ℕ} (hk : k ≠ 0) :
    constantCoeff (R := R) (hahnExtonStep ν k) = 1 := by
  rw [hahnExtonStep, map_mul, constantCoeff_one_sub_X_pow hk,
    constantCoeff_one_sub_X_pow (by omega), one_mul]

/-- The Hahn–Exton coefficients, `c_0 = 1`, `c_k = -q^k c_{k-1} / ((1 - q^k)(1 - q^{k+ν}))`. -/
noncomputable def hahnExtonCoeff (ν : ℕ) : ℕ → R⟦X⟧
  | 0 => 1
  | k + 1 => -(X ^ (k + 1)) * hahnExtonCoeff ν k *
      invOfUnit (hahnExtonStep ν (k + 1)) 1

theorem hahnExtonCoeff_recurrence (ν k : ℕ) :
    hahnExtonStep ν (k + 1) * hahnExtonCoeff (R := R) ν (k + 1) =
      -((X : R⟦X⟧) ^ (k + 1)) * hahnExtonCoeff ν k := by
  have h : hahnExtonStep (R := R) ν (k + 1) * invOfUnit (hahnExtonStep ν (k + 1)) 1 = 1 :=
    mul_invOfUnit _ _ (by rw [constantCoeff_hahnExtonStep ν (Nat.succ_ne_zero k)]; rfl)
  show hahnExtonStep ν (k + 1) * (-((X : R⟦X⟧) ^ (k + 1)) * hahnExtonCoeff ν k *
      invOfUnit (hahnExtonStep ν (k + 1)) 1) = _
  calc hahnExtonStep ν (k + 1) * (-((X : R⟦X⟧) ^ (k + 1)) * hahnExtonCoeff ν k *
        invOfUnit (hahnExtonStep ν (k + 1)) 1)
      = -((X : R⟦X⟧) ^ (k + 1)) * hahnExtonCoeff ν k *
        (hahnExtonStep ν (k + 1) * invOfUnit (hahnExtonStep ν (k + 1)) 1) := by ring
    _ = _ := by rw [h, mul_one]

theorem qPochPS_succ (a k : ℕ) :
    qPochPS (R := R) a (k + 1) = qPochPS a k * (1 - (X : R⟦X⟧) ^ (a + k)) :=
  Finset.prod_range_succ _ _

/-- Closed form: `c_k (q;q)_k (q^{ν+1};q)_k = (-1)^k q^{k(k+1)/2}`. -/
theorem hahnExtonCoeff_mul_qPoch (ν k : ℕ) :
    hahnExtonCoeff (R := R) ν k * qPochPS 1 k * qPochPS (ν + 1) k =
      (-1) ^ k * X ^ (k * (k + 1) / 2) := by
  induction k with
  | zero => simp [hahnExtonCoeff, qPochPS]
  | succ k ih =>
    have hr := hahnExtonCoeff_recurrence (R := R) ν k
    have htri : (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
      have : (k + 1) * (k + 2) = k * (k + 1) + 2 * (k + 1) := by ring
      rw [show k + 1 + 1 = k + 2 by ring, this, Nat.add_mul_div_left _ _ (by norm_num)]
    rw [qPochPS_succ, qPochPS_succ, htri]
    calc hahnExtonCoeff (R := R) ν (k + 1) * (qPochPS 1 k * (1 - (X : R⟦X⟧) ^ (1 + k))) *
          (qPochPS (ν + 1) k * (1 - (X : R⟦X⟧) ^ (ν + 1 + k)))
        = (hahnExtonStep ν (k + 1) * hahnExtonCoeff ν (k + 1)) *
          (qPochPS 1 k * qPochPS (ν + 1) k) := by
          rw [hahnExtonStep, show 1 + k = k + 1 by ring, show ν + 1 + k = k + 1 + ν by ring]
          ring
      _ = -((X : R⟦X⟧) ^ (k + 1)) * (hahnExtonCoeff ν k * qPochPS 1 k * qPochPS (ν + 1) k) := by
          rw [hr]; ring
      _ = _ := by rw [ih, pow_add, pow_succ (-1 : R⟦X⟧)]; ring

end PowerSeries
