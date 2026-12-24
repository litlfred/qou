/-
Copyright (c) 2026 QOU authors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The effective-mass term of the Hugenholtz-Van Hove split, quadratic momentum dependence

The Hugenholtz-Van Hove theorem splits the symmetry energy as
`E_sym = (1/3) t(k_F) + (1/6) k_F U₀'(k_F) + (1/2) U_sym,1`.
-- Ref: [xu-li-chen-ko2010] https://doi.org/10.1016/j.nuclphysa.2011.06.027

The middle term is the isoscalar effective-mass correction to the kinetic term. This file proves,
over any commutative ring and without division, the two facts used to read it:

* `deriv_mul_quadratic`: if the isoscalar potential is quadratic in the momentum,
  `U₀(k) = u + β k²`, then `k · U₀'(k) = 2 (U₀(k) - U₀(0))`;
* `hvh_kinetic_plus_mass`: with kinetic energy `t(k) = κ k²` (`κ = ħ²/2m`), the sum of the first two
  HVH terms is one third of `(κ + β) k²`, i.e. the bare kinetic term rescaled by `m/m* = 1 + β/κ`.
  Stated multiplied out: `6 ((1/3) t + (1/6) k U₀') = 2 (κ + β) k²`.

A potential that grows with `k` (`β > 0`) makes `m* < m` and stiffens the symmetry energy; one that
falls with `k` softens it. Which sign the strand cells give is not decided here.
-/

namespace QOU.Nuclear.HvhEffectiveMass

open Polynomial

variable {R : Type*} [CommRing R]

/-- The quadratic isoscalar potential `U₀(k) = u + β k²` as a polynomial in `k`. -/
noncomputable def quadPot (u β : R) : R[X] := C u + C β * X ^ 2

theorem quadPot_derivative (u β : R) : derivative (quadPot u β) = C (2 * β) * X := by
  unfold quadPot
  simp only [derivative_add, derivative_C, zero_add, derivative_C_mul_X_pow]
  simp [C_mul, mul_comm]

/-- For a potential quadratic in the momentum, `k U₀'(k) = 2 (U₀(k) - U₀(0))`. -/
theorem deriv_mul_quadratic (u β k : R) :
    (derivative (quadPot u β)).eval k * k = 2 * ((quadPot u β).eval k - (quadPot u β).eval 0) := by
  rw [quadPot_derivative]
  simp [quadPot]
  ring

/-- First two HVH terms, multiplied by 6: `2 t(k) + k U₀'(k) = 2 (κ + β) k²` with `t(k) = κ k²`. -/
theorem hvh_kinetic_plus_mass (κ u β k : R) :
    2 * (κ * k ^ 2) + (derivative (quadPot u β)).eval k * k = 2 * ((κ + β) * k ^ 2) := by
  rw [quadPot_derivative]
  simp
  ring

end QOU.Nuclear.HvhEffectiveMass
