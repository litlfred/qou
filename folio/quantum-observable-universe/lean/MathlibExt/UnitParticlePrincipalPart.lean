/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The principal part of `dz / log_q z` at `z = 1`

Put `t = z - 1`. The `q`-logarithm `log_q z = (z ^ h - 1) / h` is the power series

  `∑_{k ≥ 1} (h - 1)(h - 2) ⋯ (h - k + 1) / k! · t ^ k`

over any commutative `ℚ`-algebra; no division by `h` is left, so `h = 0` is allowed.

* `one_add_X_mul_derivative_logq`: `(1 + t) L' = 1 + h L` for `L = log_q`. With `L(0) = 0` this
  determines `L` (`eq_logq`). It says that `1 + h L` is `(1 + t) ^ h`, and for `h = 0`, the
  classical limit `q → 1`, that `L` is `log (1 + t)` (`one_add_X_mul_derivative_logq_zero`).
* `unitForm`: the Laurent series `1 / log_q z`, so that `d_q Li_q = unitForm · dz`.
* `unitForm_eq`: `1 / log_q z = 1 / t + (a power series)`. The principal part at `z = 1` is
  `1 / (z - 1)` for every `h`, and the ordinary residue is `1` (`coeff_unitForm_neg_one`).

LaTeX label: `def:unit-particle-state`
-/

set_option autoImplicit false

namespace UnitParticlePrincipalPart

open PowerSeries Finset

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- The coefficient of `t ^ k` in `log_q (1 + t)`. -/
def logqCoeff (h : R) : ℕ → R
  | 0 => 0
  | k + 1 => algebraMap ℚ R (1 / (k + 1).factorial) * ∏ j ∈ range k, (h - (j + 1))

/-- The `q`-logarithm `log_q z = (z ^ h - 1) / h` as a power series in `t = z - 1`. -/
def logq (h : R) : R⟦X⟧ := PowerSeries.mk (logqCoeff h)

theorem logqCoeff_one (h : R) : logqCoeff h 1 = 1 := by simp [logqCoeff]

theorem logqCoeff_succ (h : R) (m : ℕ) :
    logqCoeff h (m + 2) * (m + 2) = (h - (m + 1)) * logqCoeff h (m + 1) := by
  have hq : (algebraMap ℚ R (1 / (m + 2).factorial)) * (m + 2) =
      algebraMap ℚ R (1 / (m + 1).factorial) := by
    have : ((m : R) + 2) = algebraMap ℚ R (m + 2) := by
      rw [map_add, map_natCast, map_ofNat]
    rw [this, ← map_mul]
    congr 1
    rw [Nat.factorial_succ (m + 1)]
    push_cast
    rw [one_div, one_div, mul_inv, show (m : ℚ) + 1 + 1 = m + 2 by ring, mul_right_comm,
      inv_mul_cancel₀ (by positivity), one_mul]
  simp only [logqCoeff]
  rw [prod_range_succ, ← hq]
  ring

/-- **The equation of the `q`-logarithm**: `(1 + t) L' = 1 + h L`. -/
theorem one_add_X_mul_derivative_logq (h : R) :
    (1 + X) * derivative R (logq h) = 1 + C h * logq h := by
  ext n
  rw [add_mul, one_mul, map_add, map_add, coeff_C_mul]
  cases n with
  | zero =>
    rw [coeff_zero_X_mul]
    simp [logq, coeff_derivative, logqCoeff]
  | succ m =>
    rw [coeff_succ_X_mul, coeff_derivative, coeff_derivative, coeff_one, if_neg m.succ_ne_zero]
    simp only [logq, coeff_mk]
    have := logqCoeff_succ h m
    push_cast
    linear_combination this

/-- The equation and the value `0` at `t = 0` determine the series. -/
theorem eq_logq (h : R) {f : R⟦X⟧} (h0 : constantCoeff f = 0)
    (hf : (1 + X) * derivative R f = 1 + C h * f) : f = logq h := by
  have key : ∀ n, coeff n f = logqCoeff h n := by
    have hsucc : ∀ m, coeff (m + 1) f * (m + 1) = (if m = 0 then 1 else 0) +
        (h - m) * coeff m f := fun m => by
      have hm := congrArg (coeff m) hf
      rw [add_mul, one_mul, map_add, map_add, coeff_C_mul, coeff_derivative, coeff_one] at hm
      cases m with
      | zero => rw [coeff_zero_X_mul] at hm; simp at hm ⊢; linear_combination hm
      | succ m =>
        rw [coeff_succ_X_mul, coeff_derivative] at hm
        push_cast at hm ⊢
        linear_combination hm
    have hcancel : ∀ (m : ℕ) (a b : R), a * (m + 1) = b * (m + 1) → a = b := fun m a b hab => by
      have hu : ((m : R) + 1) * algebraMap ℚ R (1 / (m + 1)) = 1 := by
        rw [show ((m : R) + 1) = algebraMap ℚ R (m + 1) by simp, ← map_mul,
          mul_one_div_cancel (by positivity), map_one]
      calc a = a * (m + 1) * algebraMap ℚ R (1 / (m + 1)) := by rw [mul_assoc, hu, mul_one]
        _ = b := by rw [hab, mul_assoc, hu, mul_one]
    intro n
    induction n with
    | zero => simpa [logqCoeff] using h0
    | succ m ih =>
      apply hcancel m
      rw [hsucc, ih]
      cases m with
      | zero => simp [logqCoeff]
      | succ m =>
        have := logqCoeff_succ h m
        push_cast
        linear_combination -this
  ext n
  rw [key, logq, coeff_mk]

/-- In the classical limit `h = 0` the series is `log (1 + t)`: `(1 + t) L' = 1`. -/
theorem one_add_X_mul_derivative_logq_zero :
    (1 + X) * derivative R (logq (0 : R)) = 1 := by
  rw [one_add_X_mul_derivative_logq, map_zero, zero_mul, add_zero]

/-- `log_q (1 + t) / t`. -/
def logqDivX (h : R) : R⟦X⟧ := PowerSeries.mk fun k => logqCoeff h (k + 1)

theorem X_mul_logqDivX (h : R) : X * logqDivX h = logq h := by
  ext n
  cases n with
  | zero => simp [logq, logqCoeff]
  | succ m => rw [coeff_succ_X_mul, logqDivX, logq, coeff_mk, coeff_mk]

theorem constantCoeff_logqDivX (h : R) : constantCoeff (logqDivX h) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, logqDivX, coeff_mk, logqCoeff_one]

/-- The Laurent series `1 / log_q z` in `t = z - 1`. The unit particle state is the primitive of
`unitForm h · dz`, up to an additive constant. -/
noncomputable def unitForm (h : R) : LaurentSeries R :=
  HahnSeries.single (-1) 1 * HahnSeries.ofPowerSeries ℤ R (invOfUnit (logqDivX h) 1)

/-- `unitForm` is the inverse of the `q`-logarithm. -/
theorem logq_mul_unitForm (h : R) : HahnSeries.ofPowerSeries ℤ R (logq h) * unitForm h = 1 := by
  have h1 : (HahnSeries.ofPowerSeries ℤ R X) * HahnSeries.single (-1) 1 = 1 := by
    rw [HahnSeries.ofPowerSeries_X, HahnSeries.single_mul_single]
    simp
  have h2 : logqDivX h * invOfUnit (logqDivX h) 1 = 1 :=
    mul_invOfUnit _ _ (by rw [constantCoeff_logqDivX]; rfl)
  rw [unitForm, ← X_mul_logqDivX, map_mul]
  calc _ = (HahnSeries.ofPowerSeries ℤ R X * HahnSeries.single (-1) 1) *
        HahnSeries.ofPowerSeries ℤ R (logqDivX h * invOfUnit (logqDivX h) 1) := by
        rw [map_mul]; ring
    _ = 1 := by rw [h1, h2, map_one, one_mul]

/-- **The principal part at `z = 1`**: `1 / log_q z = 1 / t + g` with `g` a power series, for
every `h`. -/
theorem unitForm_eq (h : R) :
    ∃ g : R⟦X⟧, unitForm h = HahnSeries.single (-1) 1 + HahnSeries.ofPowerSeries ℤ R g := by
  obtain ⟨g, hg⟩ : X ∣ invOfUnit (logqDivX h) 1 - 1 := by
    rw [X_dvd_iff, map_sub, constantCoeff_invOfUnit]; simp
  refine ⟨g, ?_⟩
  have h1 : (HahnSeries.single (-1) 1 : LaurentSeries R) * HahnSeries.ofPowerSeries ℤ R X = 1 := by
    rw [HahnSeries.ofPowerSeries_X, HahnSeries.single_mul_single]
    simp
  rw [unitForm, eq_add_of_sub_eq hg, map_add, map_mul, mul_add, ← mul_assoc, h1, one_mul,
    (HahnSeries.ofPowerSeries ℤ R).map_one, mul_one, add_comm]

/-- The ordinary residue of `dz / log_q z` at `z = 1` is `1`, for every `h`. -/
theorem coeff_unitForm_neg_one (h : R) : (unitForm h).coeff (-1) = 1 := by
  obtain ⟨g, hg⟩ := unitForm_eq h
  have h0 : (HahnSeries.ofPowerSeries ℤ R g).coeff (-1) = 0 := by
    rw [HahnSeries.ofPowerSeries_apply]
    refine HahnSeries.embDomain_notin_range ?_
    rintro ⟨n, hn⟩
    simp at hn
  rw [hg, HahnSeries.coeff_add, h0, HahnSeries.coeff_single_same, add_zero]

end UnitParticlePrincipalPart
