/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The oscillating approximate solution of a three-term recurrence

`A cos (φ/h + c)` with `φ' = θ` and `A² sin θ` constant solves `u (x+h) + u (x-h) = 2 cos θ(x) u x` up to
`O(h²)`. The statement is about the values at the three points, so it needs no differentiability: `A₁` and
`θ₁` stand for the derivatives, and `2 A₁ sin θ + A₀ θ₁ cos θ = 0` for `A² sin θ` constant.
-/

namespace MathlibExt.ThreeTerm

theorem abs_cos_add_sub (u d : ℝ) : |Real.cos (u + d) - Real.cos u| ≤ |d| := by
  have h := Real.cos_sub_cos (u + d) u
  have h1 : (u + d - u) / 2 = d / 2 := by ring
  rw [h, h1, abs_mul, abs_mul]
  have h2 : |Real.sin (d / 2)| ≤ |d / 2| := Real.abs_sin_le_abs
  have h3 := Real.abs_sin_le_one ((u + d + u) / 2)
  have h4 : |d / 2| = |d| / 2 := by rw [abs_div]; norm_num
  have h5 : |(-2 : ℝ)| = 2 := by norm_num
  rw [h5]
  nlinarith [abs_nonneg (Real.sin (d / 2)), abs_nonneg (Real.sin ((u + d + u) / 2)), abs_nonneg d]

end MathlibExt.ThreeTerm
