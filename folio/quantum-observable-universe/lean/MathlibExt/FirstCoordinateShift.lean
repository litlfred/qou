/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Group.Prod
import Mathlib.Tactic.Abel

set_option autoImplicit false

/-!
# Shifts of the first coordinate
-/

namespace MathlibExt

variable {R P : Type*} [AddGroup R]

/-- a shift of the first coordinate -/
def shift (y : R × P) (s : R) : R × P := (y.1 + s, y.2)

@[simp] theorem shift_zero (y : R × P) : shift y 0 = y := by simp [shift]

@[simp] theorem shift_fst (y : R × P) (s : R) : (shift y s).1 = y.1 + s := rfl

@[simp] theorem shift_snd (y : R × P) (s : R) : (shift y s).2 = y.2 := rfl

theorem shift_shift (y : R × P) (s t : R) : shift (shift y s) t = shift y (s + t) := by simp [shift, add_assoc]

end MathlibExt
