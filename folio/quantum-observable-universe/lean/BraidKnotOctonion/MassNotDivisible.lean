import BraidKnotOctonion.MassLogSlopeNotVolume

/-!
# The mass of a braid class is not a multiple of `q - 1`

The mass of a braid class is not zero at `q = 1` (`MassLogSlope.massClass_one_ne_zero`), while every
multiple of `q - 1` is. So the mass is not `(q - 1) * x` for any `x` in the ground ring
(`massClass_ne_sub_one_mul`), and in particular not `(q - 1) ^ 2 * x`
(`massClass_ne_sub_one_sq_mul`), whatever coefficient sum of a braid word `x` is.
-/

set_option autoImplicit false

namespace QOU.Torsion.MassNotDivisible

open QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

variable {R K : Type*} [CommRing R] [CommRing K] [CharZero K]

/-- **The mass of a braid class is not a multiple of `q - 1`.** Here `ev` is a ring homomorphism to a
commutative ring of characteristic zero with `ev q = 1`. -/
theorem massClass_ne_sub_one_mul (ev : R →+* K) (q qi wi : R) (hev : ev q = 1) (hqi : q * qi = 1)
    (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass)
    (x : R) : massClass q qi wi hqi w hw h0 h1 c ≠ (q - 1) * x := by
  intro h
  have e : ev (massClass q qi wi hqi w hw h0 h1 c) = 0 := by
    rw [h, map_mul, map_sub, hev, map_one, sub_self, zero_mul]
  rw [map_massClass] at e
  exact MassLogSlope.massClass_one_ne_zero hev _ _ _ _ _ c e

/-- The mass of a braid class is not `(q - 1) ^ 2 * x`. -/
theorem massClass_ne_sub_one_sq_mul (ev : R →+* K) (q qi wi : R) (hev : ev q = 1)
    (hqi : q * qi = 1) (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = q ^ 2) (c : BraidClass) (x : R) :
    massClass q qi wi hqi w hw h0 h1 c ≠ (q - 1) ^ 2 * x := by
  rw [pow_two, mul_assoc]
  exact massClass_ne_sub_one_mul ev q qi wi hev hqi w hw h0 h1 c _

end QOU.Torsion.MassNotDivisible
