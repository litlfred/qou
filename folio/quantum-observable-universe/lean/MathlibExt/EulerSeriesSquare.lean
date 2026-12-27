import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The square of the `q`-Euler series

Over any commutative ring, `ŷ = Σ q^(n(n-1)/2) xⁿ` satisfies `x ŷ(qx) = ŷ - 1`, and its square satisfies a linear
`q`-difference equation of order two. `rescale q` is the operator `σ_q`.
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open PowerSeries

variable {R : Type*} [CommRing R]

theorem triangle_step (m : ℕ) : (m + 2) * (m + 2 - 1) / 2 = m + (m + 1) + m * (m - 1) / 2 := by
  have h1 := Nat.triangle_succ (m + 1)
  have h2 := Nat.triangle_succ m
  simp only [Nat.add_sub_cancel, show m + 1 + 1 = m + 2 from rfl] at h1 h2
  rw [h1, h2]; ring

/-- The `q`-Euler series `Σ q^(n(n-1)/2) xⁿ`. -/
def eulerSeries (q : R) : PowerSeries R := PowerSeries.mk fun n => q ^ (n * (n - 1) / 2)

theorem X_mul_rescale_eulerSeries (q : R) :
    X * rescale q (eulerSeries q) = eulerSeries q - 1 := by
  ext n
  rcases n with _ | n
  · simp [eulerSeries]
  · rw [coeff_succ_X_mul, coeff_rescale, map_sub, eulerSeries, coeff_mk, coeff_mk, coeff_one,
      if_neg n.succ_ne_zero, sub_zero, ← pow_add]
    congr 1
    rw [Nat.triangle_succ, add_comm]

theorem X_mul_rescale_rescale (q : R) :
    C q * X * rescale q (rescale q (eulerSeries q)) = rescale q (eulerSeries q) - 1 := by
  have h := congrArg (rescale q) (X_mul_rescale_eulerSeries q)
  rwa [map_mul, map_sub, map_one, rescale_X] at h

/-- **Equation (4.12.1)** of Di Vizio, Ramis, Sauloy and Zhang: `Δ Ŷ = 1 + x`, where
`Δ = q² x³ σ_q² - x (1 + x) σ_q + 1`. -/
theorem eulerSeries_sq_eq (q : R) :
    C q ^ 2 * X ^ 3 * rescale q (rescale q (eulerSeries q ^ 2)) -
      X * (1 + X) * rescale q (eulerSeries q ^ 2) + eulerSeries q ^ 2 = 1 + X := by
  have h1 := X_mul_rescale_eulerSeries q
  have h2 := X_mul_rescale_rescale q
  rw [map_pow, map_pow]
  linear_combination (X * (C q * X * rescale q (rescale q (eulerSeries q)) + rescale q
      (eulerSeries q) - 1)) * h2 -
    (X * rescale q (eulerSeries q) + eulerSeries q + 1) * h1

/-- **Theorem 4.13, first statement**: `Δ = (x σ_q - 1)(x² σ_q - 1)`.

Cited result: equations-aux-q-differences#theorem:4.13 -/
theorem operator_factor (q : R) (f : PowerSeries R) :
    C q ^ 2 * X ^ 3 * rescale q (rescale q f) - X * (1 + X) * rescale q f + f =
      X * rescale q (X ^ 2 * rescale q f - f) - (X ^ 2 * rescale q f - f) := by
  rw [map_sub, map_mul, map_pow, rescale_X]
  ring

theorem coeff_sq_add_two (q : R) (k : ℕ) : coeff (k + 2) (eulerSeries q ^ 2) =
    2 * q ^ ((k + 2) * (k + 1) / 2) + q ^ k * coeff k (eulerSeries q ^ 2) := by
  have h : eulerSeries q ^ 2 = 1 + 2 * (X * rescale q (eulerSeries q)) +
      X * (X * rescale q (eulerSeries q ^ 2)) := by
    rw [map_pow]
    linear_combination (-(X * rescale q (eulerSeries q)) - eulerSeries q - 1) *
        X_mul_rescale_eulerSeries q
  conv_lhs => rw [h, X_mul_rescale_eulerSeries]
  rw [map_add, map_add, coeff_one, if_neg (by omega), coeff_succ_X_mul, coeff_succ_X_mul,
      coeff_rescale,
    two_mul, map_add, map_sub, coeff_one, if_neg (by omega), eulerSeries, coeff_mk]
  simp only [show k + 2 - 1 = k + 1 from rfl]
  ring

theorem coeff_sq_zero (q : R) : coeff 0 (eulerSeries q ^ 2) = 1 := by
  rw [coeff_zero_eq_constantCoeff_apply, map_pow]; simp [eulerSeries,
      ← coeff_zero_eq_constantCoeff_apply]

theorem coeff_sq_one (q : R) : coeff 1 (eulerSeries q ^ 2) = 2 := by
  rw [pow_two, coeff_mul, Finset.Nat.sum_antidiagonal_succ]
  simp [eulerSeries]; norm_num

end MathlibExt.TwoLevel
