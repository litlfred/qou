import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.LinearAlgebra.Determinant

/-!
# The modulus of a unit of an algebra

Let `A` be an algebra over an ordered commutative ring.  The modulus of a unit `g` is the absolute
value of the determinant of left multiplication by `g`.  It is multiplicative and positive.

* `UnitModulus.modulus`: the modulus.
* `UnitModulus.modulus_mul`, `UnitModulus.modulus_pos`: the two properties.
-/

namespace MathlibExt.UnitModulus

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]

variable (R) in
/-- The absolute value of the determinant of left multiplication. -/
noncomputable def modulus (g : Aˣ) : R := |LinearMap.det (LinearMap.mulLeft R (g : A))|

theorem modulus_mul (g h : Aˣ) : modulus R (g * h) = modulus R g * modulus R h := by
  rw [modulus, Units.val_mul, LinearMap.mulLeft_mul, LinearMap.det_comp, abs_mul]
  rfl

theorem modulus_pos (g : Aˣ) : 0 < modulus R g := by
  have h : modulus R g * modulus R g⁻¹ = 1 := by
    rw [← modulus_mul, mul_inv_cancel, modulus, Units.val_one, LinearMap.mulLeft_one, LinearMap.det_id,
      abs_one]
  exact lt_of_le_of_ne (abs_nonneg _) fun h₀ => by rw [← h₀, zero_mul] at h; exact zero_ne_one h

end MathlibExt.UnitModulus
