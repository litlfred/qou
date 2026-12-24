/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.Linarith

/-!
# Seifert homology spheres: the surgery sum and its expansion
-/

set_option autoImplicit false


namespace Complex.LineResidue

/-- A horizontal line misses a point at another height. -/
theorem line_sub_ne {a : ℂ} {y : ℝ} (h : a.im ≠ y) (x : ℝ) : (x : ℂ) + y * I - a ≠ 0 := fun h0 => by
  have := congrArg im h0; simp at this; exact h (by linarith)

end Complex.LineResidue
