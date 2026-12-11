/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Laurent polynomials: the reflection identity

Algebraic half of `QOU.Transcendental.Nuclear.LaurentBoundedness` (per-theorem transcendental
strangler). Over any commutative ring, with `1/x` read as `Ring.inverse x` and `x ≠ 0` as
`IsUnit x`: `P(x)/xᵐ` is the honest polynomial `reflect m P` read at `1/x`, and its constant
term is `P.coeff m`. The boundedness-at-infinity argument is the transcendental half's step.
-/

namespace QOU.QBeta.LaurentBoundedness

open Polynomial

/-- **The reflection identity.**  `P(x)/x^m` IS an honest polynomial, read at `1/x`. -/
theorem laurent_reflect {R : Type*} [CommRing R] (P : R[X]) (m : ℕ) (x : R) (hx : IsUnit x)
    (hdeg : P.natDegree ≤ m) :
    eval x P * Ring.inverse (x ^ m) = eval (Ring.inverse x) (reflect m P) := by
  letI : Invertible x := hx.invertible
  have hkey := Polynomial.eval₂_reflect_mul_pow (RingHom.id R) x m P hdeg
  simp only [eval₂_id] at hkey
  rw [← Ring.inverse_invertible] at hkey
  rw [← hkey, mul_assoc, Ring.mul_inverse_cancel _ (hx.pow m), mul_one]

/-- The constant is `P.coeff m`, spelled without `reflect`. -/
theorem laurent_const_coeff {R : Type*} [Semiring R] (P : R[X]) (m : ℕ) :
    (reflect m P).coeff 0 = P.coeff m := by
  rw [coeff_reflect, revAt_le (Nat.zero_le m), Nat.sub_zero]

end QOU.QBeta.LaurentBoundedness
