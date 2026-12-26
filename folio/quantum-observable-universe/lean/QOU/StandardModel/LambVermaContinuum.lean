/-
  The Verma-module continuation of the q-deformed Coulomb levels has a positive threshold.

  The q-analogue of `n²` used by the probe `computations/probes/lamb_verma_continuum/` is
  `N(n) = (x − x⁻¹)² / (s − s⁻¹)²` with `x = q^{n/2}`, `s = q^{1/2}`: the `U_q(sl₂)` Verma
  Casimir `x² + x⁻²` shifted by `2`. Bound levels are `E_n = −1/(2 N(n))`. The continuation
  `n ↦ iη` puts `x` on the unit circle, where `x + x⁻¹ = 2c` with `c = cos(aη)`, `c² ≤ 1`.

  * `casimir_shift`: `(x − x⁻¹)² = (x² + x⁻²) − 2` (the Casimir, shifted).
  * `continuation_square`: if `x + x⁻¹ = 2c` then `(x − x⁻¹)² = 4(c² − 1)`; so on the continuum
    the q-analogue of `n²` is `−4(1 − c²)/(s − s⁻¹)²`, non-positive, and the energy is positive.
  * `threshold_bound`: if `2E·d = S` with `S ≥ 0` and `0 < d ≤ 1` (here `d = 1 − c² = sin²(aη)`,
    `S = sinh²(a)`), then `S ≤ 2E`: every continuum energy is at least the threshold `S/2`.
  * `threshold_attained_iff`: for `S > 0`, `2E = S` exactly when `d = 1`, i.e. `c = 0`.

  Ring-first: `casimir_shift` and `continuation_square` hold in any commutative ring with `x` a
  unit; the threshold lemmas need only an ordered commutative ring. No division, no field,
  no transcendental function. The identification of `d` with `sin²(aη)` and of `S` with
  `sinh²(a)` is the real realisation and is not used in any proof.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith


namespace QOU.StandardModel.LambVermaContinuum

section Ring

variable {R : Type*} [CommRing R]

/-- The Verma Casimir `x² + x⁻²`, shifted by `2`, is the square `(x − x⁻¹)²`. -/
theorem casimir_shift (x : Rˣ) :
    ((x : R) - ((x⁻¹ : Rˣ) : R)) ^ 2 = ((x : R) ^ 2 + ((x⁻¹ : Rˣ) : R) ^ 2) - 2 := by
  have h : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  linear_combination (-2 : R) * h

/-- **Continuation identity.** On `x + x⁻¹ = 2c`, the square `(x − x⁻¹)²` is `4(c² − 1)`. -/
theorem continuation_square (x : Rˣ) (c : R) (hc : (x : R) + ((x⁻¹ : Rˣ) : R) = 2 * c) :
    ((x : R) - ((x⁻¹ : Rˣ) : R)) ^ 2 = 4 * (c ^ 2 - 1) := by
  have h : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  have hsq : ((x : R) + ((x⁻¹ : Rˣ) : R)) ^ 2 = (2 * c) ^ 2 := by rw [hc]
  linear_combination hsq - 4 * h

end Ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The continuum energy is non-negative. -/
theorem energy_nonneg (E S d : R) (hS : 0 ≤ S) (hd : 0 < d) (h : 2 * E * d = S) :
    0 ≤ E := by
  by_contra hE
  push_neg at hE
  have : 2 * E * d < 0 := by
    have h2E : 2 * E < 0 := by linarith
    exact mul_neg_of_neg_of_pos h2E hd
  linarith

/-- **Threshold bound.** If `2E·d = S`, `S ≥ 0` and `0 < d ≤ 1`, then `S ≤ 2E`. -/
theorem threshold_bound (E S d : R) (hS : 0 ≤ S) (hd0 : 0 < d) (hd1 : d ≤ 1)
    (h : 2 * E * d = S) : S ≤ 2 * E := by
  have hE : 0 ≤ E := energy_nonneg E S d hS hd0 h
  have h2E : 0 ≤ 2 * E := by linarith
  have : 2 * E * d ≤ 2 * E * 1 := mul_le_mul_of_nonneg_left hd1 h2E
  linarith

/-- **The threshold is attained exactly at `d = 1`** (`c = 0`), when `S > 0`. -/
theorem threshold_attained_iff (E S d : R) (hS : 0 < S) (h : 2 * E * d = S) :
    2 * E = S ↔ d = 1 := by
  constructor
  · intro hE
    have hS' : S * d = S * 1 := by linear_combination h - d * hE
    exact mul_left_cancel₀ (ne_of_gt hS) hS'
  · intro hd
    rw [hd, mul_one] at h
    exact h

end Order

end QOU.StandardModel.LambVermaContinuum
