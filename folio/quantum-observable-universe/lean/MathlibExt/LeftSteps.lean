/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Real.Archimedean

/-!
# The least number of translates that enters the right half plane

For `Re b > 0`, `leftSteps b w` is the least natural number `m` with `Re (w + m b) > 0`. It is given
by a formula, so no choice is made. Faddeev's integral uses it to leave its half plane.
-/

set_option autoImplicit false

namespace Complex.Faddeev

/-- The least `m` with `0 < Re (w + m b)` when `0 < Re b` -/
noncomputable def leftSteps (b w : ℂ) : ℕ := (⌊-w.re / b.re⌋ + 1).toNat

/-- `leftSteps b w` is the least `m` with `0 < Re (w + m b)`. -/
theorem leftSteps_le_iff {b w : ℂ} (hb : 0 < b.re) (m : ℕ) : leftSteps b w ≤ m ↔ 0 < (w + m * b).re := by
  rw [leftSteps, Int.toNat_le, Int.add_one_le_iff, Int.floor_lt, div_lt_iff₀ hb]
  simp only [add_re, mul_re, natCast_re, natCast_im, zero_mul, sub_zero, Int.cast_natCast]
  constructor <;> intro h <;> linarith

end Complex.Faddeev
