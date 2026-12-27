/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.GroupWithZero.Basic

set_option autoImplicit false

/-!
# The plane sextic of Hulek and Craig

The affine equation is `X (Y⁵ + 1) + (X Y)² - X⁴ Y - 2 Y³ = 0`. In the Kummer model `t⁵ x² (x - 1) = -(x + 1)` of the function field of
Bring's curve its solution is `X = 2 t⁴ x² / (x + 1)`, `Y = -t³ x`.

The functions `v₁ = Y³ - X`, `v₂ = X Y² - 1`, `v₃ = Y - X²`, `v₄ = Y (X² - Y)` satisfy `v₁ v₂ + v₃ v₄ = 0`. The quotients `v₁ / v₃` and
`v₃ / v₂` are the projections to the two rulings of this quadric; they are `t` and `-1 / (x t²)`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, equations (2), (3), (4).
-/

namespace BringHulekCraig

variable {R : Type*} [CommRing R]

/-- The equation of Hulek and Craig. -/
def sextic (X Y : R) : R := X * (Y ^ 5 + 1) + (X * Y) ^ 2 - X ^ 4 * Y - 2 * Y ^ 3

/-- The equation is `v₁ v₂ + v₃ v₄ = 0`. -/
theorem sextic_eq (X Y : R) : sextic X Y = (Y ^ 3 - X) * (X * Y ^ 2 - 1) + (Y - X ^ 2) * (Y * (X ^ 2 - Y)) := by
  rw [sextic]; ring

variable [IsDomain R] {x t X Y : R}

/-- The projections to the two rulings are `t` and `-1 / (x t²)`. -/
theorem rulings (h : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)) (h1 : x + 1 ≠ 0) (hX : X * (x + 1) = 2 * t ^ 4 * x ^ 2) (hY : Y = -(t ^ 3 * x)) :
    Y ^ 3 - X = t * (Y - X ^ 2) ∧ X * Y ^ 2 - 1 = -(x * t ^ 2 * (Y - X ^ 2)) := by
  constructor <;> refine mul_left_cancel₀ (pow_ne_zero 2 h1) ?_ <;> rw [hY]
  · linear_combination -(t ^ 4 * x * (x - 1)) * h + (-(x + 1) + t * (X * (x + 1) + 2 * t ^ 4 * x ^ 2)) * hX
  · linear_combination (-(x + 1) - 2 * t ^ 5 * x ^ 2) * h +
      (-(x * t ^ 2) * (X * (x + 1) + 2 * t ^ 4 * x ^ 2) + (x + 1) * (t ^ 3 * x) ^ 2) * hX

/-- The functions satisfy the equation of Hulek and Craig. -/
theorem sextic_eq_zero (h : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)) (h1 : x + 1 ≠ 0) (hX : X * (x + 1) = 2 * t ^ 4 * x ^ 2)
    (hY : Y = -(t ^ 3 * x)) : sextic X Y = 0 := by
  obtain ⟨e1, e2⟩ := rulings h h1 hX hY
  rw [sextic_eq, e1, e2]
  linear_combination -(Y - X ^ 2) ^ 2 * hY

/-- The function `v₃` is not zero. -/
theorem sub_sq_ne_zero (h : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)) (h1 : x + 1 ≠ 0) (h0 : x ≠ 0) (ht : t ≠ 0)
    (hg : x ^ 2 - 4 * x - 1 ≠ 0) (hX : X * (x + 1) = 2 * t ^ 4 * x ^ 2) (hY : Y = -(t ^ 3 * x)) : Y - X ^ 2 ≠ 0 := fun h3 =>
  mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 3 ht) h0) h1) hg (by
    rw [hY] at h3
    linear_combination -(x + 1) ^ 2 * (x - 1) * h3 - 4 * t ^ 3 * x ^ 2 * h - (x - 1) * (X * (x + 1) + 2 * t ^ 4 * x ^ 2) * hX)

end BringHulekCraig
