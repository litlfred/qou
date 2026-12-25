import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.HalfSpaceGroup — the half-space group acts linearly on the hyperboloid

The affine maps `w ↦ (a, b) + t w` of the plane, with `t` a unit with inverse `u`, form a group. Put
`C = (a² + b² + t² + 1)u/2`, `Y₀ = a u`, `Y₁ = b u`, `Y₂ = (a² + b² + t² - 1)u/2`. Then `C² = 1 + Y₀² + Y₁² + Y₂²`, and `C` and `Y` of a product
are linear in `C` and `Y` of the second factor. All identities hold over every commutative ring in which 2 has an inverse `h`. The real case,
with `t > 0`, is the upper half-space model of hyperbolic space, and `C = cosh d(x, 1)`.
-/

set_option autoImplicit false

namespace QOU.Core.HalfSpaceGroup

variable {R : Type*} [CommRing R]

/-- The time coordinate on the hyperboloid. -/
def C (h a b t u : R) : R := (a ^ 2 + b ^ 2 + t ^ 2 + 1) * u * h

/-- The last space coordinate on the hyperboloid. -/
def Y (h a b t u : R) : R := (a ^ 2 + b ^ 2 + t ^ 2 - 1) * u * h

variable {h a b t u : R}

/-- `C` is symmetric in the coordinates of the plane. -/
theorem C_comm : C h a b t u = C h b a t u := by unfold C; ring

/-- `Y₂` is symmetric in the coordinates of the plane. -/
theorem Y_comm : Y h a b t u = Y h b a t u := by unfold Y; ring

/-- `t (C - Y₂) = 1`. -/
theorem mul_sub_eq_one (hh : 2 * h = 1) (hu : t * u = 1) : t * (C h a b t u - Y h a b t u) = 1 := by
  unfold C Y; linear_combination t * u * hh + hu

/-- The equation of the hyperboloid. -/
theorem sq_eq (hh : 2 * h = 1) (hu : t * u = 1) : C h a b t u ^ 2 = 1 + ((a * u) ^ 2 + (b * u) ^ 2 + Y h a b t u ^ 2) := by
  unfold C Y
  linear_combination (a ^ 2 + b ^ 2 + t ^ 2) * u ^ 2 * (2 * h + 1) * hh + (t * u + 1) * hu

/-- `C` of the inverse. -/
theorem C_inv (hu : t * u = 1) : C h (-(u * a)) (-(u * b)) u t = C h a b t u := by
  unfold C
  linear_combination h * ((a ^ 2 + b ^ 2) * u + u - t) * hu

/-- `Y₂` of the inverse. -/
theorem Y_inv (hh : 2 * h = 1) (hu : t * u = 1) : Y h (-(u * a)) (-(u * b)) u t = C h a b t u - t := by
  unfold C Y
  linear_combination h * ((a ^ 2 + b ^ 2) * u + u - t) * hu - t * hh

variable {x y s v : R}

/-- `C` of a product. -/
theorem C_mul (hh : 2 * h = 1) (hu : t * u = 1) :
    C h (a + t * x) (b + t * y) (t * s) (u * v) = C h a b t u * C h x y s v +
      (t * (a * u) * (x * v) + t * (b * u) * (y * v) + (t - C h a b t u) * Y h x y s v) := by
  unfold C Y
  linear_combination u * v * (a * t * x + b * t * y - h * (a ^ 2 + b ^ 2 + t ^ 2 + 1)) * hh + h * t * v * (s ^ 2 + x ^ 2 + y ^ 2 - 1) * hu

/-- `Y₂` of a product. -/
theorem Y_mul (hh : 2 * h = 1) (hu : t * u = 1) :
    Y h (a + t * x) (b + t * y) (t * s) (u * v) = C h x y s v * Y h a b t u +
      (t * (a * u * (x * v) + b * u * (y * v) + Y h x y s v) - Y h a b t u * Y h x y s v) := by
  unfold C Y
  linear_combination u * v * (a * t * x + b * t * y - h * (a ^ 2 + b ^ 2 + t ^ 2 - 1)) * hh + h * t * v * (s ^ 2 + x ^ 2 + y ^ 2 - 1) * hu

/-- `Y₀` and `Y₁` of a product. -/
theorem Y₀_mul (hh : 2 * h = 1) (hu : t * u = 1) :
    (a + t * x) * (u * v) = C h x y s v * (a * u) + (x * v - a * u * Y h x y s v) := by
  unfold C Y
  linear_combination x * v * hu - a * u * v * hh

end QOU.Core.HalfSpaceGroup
