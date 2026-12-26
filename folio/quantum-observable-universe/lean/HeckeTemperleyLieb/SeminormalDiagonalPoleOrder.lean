import HeckeTemperleyLieb.SeminormalParam
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Pole order at `q = 0` of a seminormal diagonal entry

In Hoefsmit's seminormal form the generator `σ_i` acts on the basis vector of a standard tableau with
diagonal entry `a(ρ) = (q - q⁻¹)/(1 - q^{-2ρ})`, where `ρ` is the axial distance; `seminormalParam q ρ` is
this entry over a commutative ring. The base here is any commutative ring in which `q` and `1 - q^{-2ρ}` are
units. Two identities without inverses determine the entry:

* `q (1 - q^{2(m+1)}) a = q² - 1` for `ρ = -(m + 1)` (`mul_param_neg`);
* `(1 - q^{2(m+1)}) a = q^{2m+1} (1 - q²)` for `ρ = m + 1` (`mul_param_pos`).

A valuation `v` of the ring with `v q < 1` measures the order at `q = 0`. Both `q² - 1` and `1 - q^{2(m+1)}`
have valuation `1`, so `v(a) = v(q)⁻¹` in the first case, a simple pole (`valuation_param_neg`), and
`v(a) = v(q)^{2m+1}` in the second, a zero of order `2m + 1` (`valuation_param_pos`).

The units are needed: they are the denominators of the entry. No field and no absence of zero divisors is
assumed.

-- Ref: [hoefsmit1974] seminormal form of the Hecke algebra representations
-/

namespace QOU.BraidKnot.SeminormalDiagonalPoleOrder

open QOU.SchurWeyl QOU.SchurWeyl.Seminormal QOU.SchurWeyl.GenericParameter

variable {R : Type*} [CommRing R] {q : R}

/-- The entry at axial distance `ρ = -(m + 1)`, without inverses. -/
theorem mul_param_neg (hq : IsUnit q) (m : ℕ) (hu : IsUnit (1 - rzpow q (-2 * -((m : ℤ) + 1)))) :
    q * (1 - q ^ (2 * (m + 1))) * seminormalParam q (-((m : ℤ) + 1)) = q ^ 2 - 1 := by
  have e : (-2 : ℤ) * -((m : ℤ) + 1) = ((2 * (m + 1) : ℕ) : ℤ) := by push_cast; ring
  have hi := Ring.mul_inverse_cancel q hq
  have hw := Ring.mul_inverse_cancel _ hu
  unfold seminormalParam
  rw [e, rzpow_natCast] at hw ⊢
  linear_combination (q * (q - Ring.inverse q)) * hw - hi

/-- The entry at axial distance `ρ = m + 1`, without inverses. -/
theorem mul_param_pos (hq : IsUnit q) (m : ℕ) (hu : IsUnit (1 - rzpow q (-2 * ((m : ℤ) + 1)))) :
    (1 - q ^ (2 * (m + 1))) * seminormalParam q ((m : ℤ) + 1) = q ^ (2 * m + 1) * (1 - q ^ 2) := by
  have e : (-2 : ℤ) * ((m : ℤ) + 1) = -((2 * (m + 1) : ℕ) : ℤ) := by push_cast; ring
  have hi := Ring.mul_inverse_cancel q hq
  have hw := Ring.mul_inverse_cancel _ hu
  have hx : q ^ (2 * (m + 1)) * Ring.inverse q ^ (2 * (m + 1)) = 1 := by rw [← mul_pow, hi, one_pow]
  unfold seminormalParam
  rw [e, rzpow_neg_natCast] at hw ⊢
  have hp : q ^ (2 * (m + 1)) = q ^ (2 * m + 1) * q := by ring
  linear_combination (-(q ^ (2 * (m + 1)) * (q - Ring.inverse q))) * hw +
    (-((q - Ring.inverse q) * Ring.inverse (1 - Ring.inverse q ^ (2 * (m + 1))))) * hx +
    q ^ (2 * m + 1) * hi + (Ring.inverse q - q) * hp

variable {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation R Γ₀)

lemma valuation_one_sub_pow (hvq : v q < 1) {n : ℕ} (hn : n ≠ 0) : v (1 - q ^ n) = 1 := by
  have h : v (q ^ n) < v 1 := by
    rw [map_pow, map_one]; exact pow_lt_one₀ zero_le' hvq hn
  rw [Valuation.map_sub_eq_of_lt_left v h, map_one]

/-- **A simple pole for `ρ = -(m + 1)`.** -/
theorem valuation_param_neg (hq : IsUnit q) (hvq : v q < 1) (m : ℕ)
    (hu : IsUnit (1 - rzpow q (-2 * -((m : ℤ) + 1)))) :
    v (seminormalParam q (-((m : ℤ) + 1))) = (v q)⁻¹ := by
  have h := congrArg v (mul_param_neg hq m hu)
  rw [map_mul, map_mul, valuation_one_sub_pow v hvq (by omega), Valuation.map_sub_swap,
    valuation_one_sub_pow v hvq (by omega), mul_one] at h
  exact eq_inv_of_mul_eq_one_right h

/-- **A zero of order `2m + 1` for `ρ = m + 1`.** -/
theorem valuation_param_pos (hq : IsUnit q) (hvq : v q < 1) (m : ℕ)
    (hu : IsUnit (1 - rzpow q (-2 * ((m : ℤ) + 1)))) :
    v (seminormalParam q ((m : ℤ) + 1)) = v q ^ (2 * m + 1) := by
  have h := congrArg v (mul_param_pos hq m hu)
  rwa [map_mul, map_mul, valuation_one_sub_pow v hvq (by omega), valuation_one_sub_pow v hvq (by omega),
    one_mul, mul_one, map_pow] at h

end QOU.BraidKnot.SeminormalDiagonalPoleOrder
