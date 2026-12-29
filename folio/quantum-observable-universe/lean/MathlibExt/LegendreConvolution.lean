/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The Legendre recurrence for a convolution

If `2 (k + 1) g (k + 1) = (2 k + 1) g k` and `u v = 1`, the sums `∑ g i u ^ i * (g j v ^ j)` over `i + j = m`
satisfy the recurrence of the Legendre polynomials at `(u + v) / 2`.
-/

namespace MathlibExt.LegendreSum

open PowerSeries Finset

variable {R : Type*} [CommRing R]

/-- the convolution -/
def conv (g : ℕ → R) (u v : R) (m : ℕ) : R := ∑ p ∈ antidiagonal m, (g p.1 * u ^ p.1) * (g p.2 * v ^ p.2)

variable {g : ℕ → R} (hg : ∀ k : ℕ, 2 * ((k : R) + 1) * g (k + 1) = (2 * k + 1) * g k)
include hg

theorem series_eq (u : R) : 2 * (1 - C u * X) * (PowerSeries.derivative (R := R)) (mk fun k => g k * u ^ k) = C u * mk fun k => g k * u ^ k := by
  have e : 2 * (1 - C u * X) * (PowerSeries.derivative (R := R)) (mk fun k => g k * u ^ k) =
      C 2 * (PowerSeries.derivative (R := R)) (mk fun k => g k * u ^ k) - C (2 * u) * (X * (PowerSeries.derivative (R := R)) (mk fun k => g k * u ^ k)) := by
    rw [map_mul, map_ofNat]; ring
  rw [e]
  ext n
  rw [map_sub, coeff_C_mul, coeff_C_mul, coeff_C_mul, coeff_derivative, coeff_mk, coeff_mk]
  cases n with
  | zero => rw [coeff_zero_X_mul]; have := hg 0; push_cast at *; linear_combination u * this
  | succ n =>
    rw [coeff_succ_X_mul, coeff_derivative, coeff_mk]
    have := hg (n + 1); push_cast at *
    linear_combination u ^ (n + 2) * this

theorem conv_series {u v : R} (h : u * v = 1) :
    2 * (1 - C (u + v) * X + X * X) * (PowerSeries.derivative (R := R)) (mk (conv g u v)) = (C (u + v) - 2 * X) * mk (conv g u v) := by
  have e : mk (conv g u v) = (mk fun k => g k * u ^ k) * mk fun k => g k * v ^ k := by
    ext n; rw [coeff_mul, coeff_mk]; simp only [coeff_mk]; rfl
  have a := series_eq hg u
  have b := series_eq hg v
  have hc : C u * C v = (1 : PowerSeries R) := by rw [← map_mul, h, map_one]
  rw [e, Derivation.leibniz, smul_eq_mul, smul_eq_mul, map_add]
  linear_combination (mk fun k => g k * v ^ k) * (1 - C v * X) * a + (mk fun k => g k * u ^ k) * (1 - C u * X) * b +
    (-2 * X * ((mk fun k => g k * u ^ k) * mk fun k => g k * v ^ k) - 2 * X * X *
      ((mk fun k => g k * u ^ k) * (PowerSeries.derivative (R := R)) (mk fun k => g k * v ^ k) +
        (mk fun k => g k * v ^ k) * (PowerSeries.derivative (R := R)) (mk fun k => g k * u ^ k))) * hc

/-- **The recurrence of the Legendre polynomials.** -/
theorem conv_rec {u v : R} (h : u * v = 1) (m : ℕ) :
    2 * ((m : R) + 2) * conv g u v (m + 2) + 2 * (m + 1) * conv g u v m =
      (2 * m + 3) * (u + v) * conv g u v (m + 1) := by
  have e : 2 * (1 - C (u + v) * X + X * X) * (PowerSeries.derivative (R := R)) (mk (conv g u v)) =
      C 2 * (PowerSeries.derivative (R := R)) (mk (conv g u v)) - C (2 * (u + v)) * (X * (PowerSeries.derivative (R := R)) (mk (conv g u v))) +
        C 2 * (X * (X * (PowerSeries.derivative (R := R)) (mk (conv g u v)))) := by
    rw [map_mul, map_ofNat]; ring
  have f : (C (u + v) - 2 * X) * mk (conv g u v) = C (u + v) * mk (conv g u v) - C 2 * (X * mk (conv g u v)) := by
    rw [map_ofNat]; ring
  have q := conv_series hg h
  rw [e, f] at q
  have q := congrArg (coeff (m + 1)) q
  rw [map_add, map_sub, map_sub, coeff_C_mul, coeff_C_mul, coeff_C_mul, coeff_C_mul, coeff_C_mul, coeff_succ_X_mul,
    coeff_succ_X_mul, coeff_succ_X_mul, coeff_derivative, coeff_derivative, coeff_mk, coeff_mk, coeff_mk] at q
  have x : coeff m (X * (PowerSeries.derivative (R := R)) (mk (conv g u v))) = m * conv g u v m := by
    cases m with
    | zero => rw [coeff_zero_X_mul]; simp
    | succ n => rw [coeff_succ_X_mul, coeff_derivative, coeff_mk]; push_cast; ring
  rw [x] at q
  push_cast at q
  linear_combination q

end MathlibExt.LegendreSum
