/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The linear change of coordinates of Klein's quartic

`kleinLin w`, for a seventh root of unity `w`, carries Klein's quartic to the member of the family `𝒞_t` that is isomorphic to it. It
is injective over every commutative ring in which 2 and 7 are invertible.
-/

set_option autoImplicit false

namespace CompactSurface

variable {R : Type*} [CommRing R]

/-- The circulant change of coordinates that carries Klein's quartic to `𝒞_t`. -/
def kleinLin (w : R) : (Fin 3 → R) →ₗ[R] (Fin 3 → R) where
  toFun v := ![(1 + w + w ^ 3 + w ^ 4) * v 1 + (w ^ 2 + w ^ 3) * v 0 + v 2,
    (1 + w + w ^ 3 + w ^ 4) * v 0 + (w ^ 2 + w ^ 3) * v 2 + v 1,
    (1 + w + w ^ 3 + w ^ 4) * v 2 + (w ^ 2 + w ^ 3) * v 1 + v 0]
  map_add' v v' := funext fun i => by
    fin_cases i <;> simp <;> ring
  map_smul' c v := funext fun i => by
    fin_cases i <;> simp <;> ring

/-- The determinant of `kleinLin w` divides 28, so `kleinLin w` is injective when 28 is invertible. -/
theorem kleinLin_injective (h28 : IsUnit (28 : R)) {w : R} (hw : 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0) :
    Function.Injective (kleinLin w) := by
  refine (injective_iff_map_eq_zero _).2 fun v h => ?_
  set a := 1 + w + w ^ 3 + w ^ 4 with ha
  set b := w ^ 2 + w ^ 3 with hb
  have e0 : a * v 1 + b * v 0 + v 2 = 0 := congrFun h 0
  have e1 : a * v 0 + b * v 2 + v 1 = 0 := congrFun h 1
  have e2 : a * v 2 + b * v 1 + v 0 = 0 := congrFun h 2
  have hd : IsUnit (a ^ 3 + b ^ 3 + 1 - 3 * a * b) := by
    refine isUnit_of_dvd_unit ⟨6 * w ^ 5 + w ^ 4 + 2 * w ^ 3 + 5 * w ^ 2 - w + 8, ?_⟩ h28
    rw [ha, hb]
    linear_combination -(6 * w ^ 11 + 13 * w ^ 10 + 4 * w ^ 9 + 21 * w ^ 8 + 53 * w ^ 7 - w ^ 6 - 11 * w ^ 5 + 55 * w ^ 4
      - 4 * w ^ 3 - 15 * w ^ 2 + 34 * w - 12) * hw
  have z1 : v 1 = 0 := hd.mul_right_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 1 = 0 by
    linear_combination (a ^ 2 - b) * e0 + (1 - a * b) * e1 + (b ^ 2 - a) * e2)
  have z0 : v 0 = 0 := hd.mul_right_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 0 = 0 by
    linear_combination (b ^ 2 - a) * e0 + (a ^ 2 - b) * e1 + (1 - a * b) * e2)
  have z2 : v 2 = 0 := hd.mul_right_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 2 = 0 by
    linear_combination (1 - a * b) * e0 + (b ^ 2 - a) * e1 + (a ^ 2 - b) * e2)
  funext i
  fin_cases i <;> assumption

end CompactSurface
