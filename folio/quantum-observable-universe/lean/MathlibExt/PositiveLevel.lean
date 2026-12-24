/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Nat.Cast.Order.Basic
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# The level `k (r - 2) + 2` is positive for `r > 2`
-/

namespace MathlibExt

theorem level_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {r : R} (hr : 2 < r)
    (k : ℕ) : 0 < (k : R) * (r - 2) + 2 := by
  have : 0 ≤ (k : R) * (r - 2) := mul_nonneg k.cast_nonneg (by linarith)
  linarith

end MathlibExt
