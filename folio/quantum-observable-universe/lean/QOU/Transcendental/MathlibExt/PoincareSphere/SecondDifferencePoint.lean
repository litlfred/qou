/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# One second difference of `e^{-s m²}`

For `0 < s ≤ 1/4` and `m > 0` the second difference of `x ↦ e^{-s x²}` at `m - 1, m, m + 1` is
`2 e^{-s m²} (e^{-s} cosh (2 s m) - 1)`. As `cosh x ≤ e^{x²/2}`, it is at most `18 s e^{-s m²/4}`.

Archimedean step: T3 abs_second_difference_le (bounds for the exponential function).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

/-- The second difference of `x ↦ e^{-s x²}` at `m` is at most `18 s e^{-s m²/4}`. -/
theorem abs_second_difference_le {s m : ℝ} (hs : 0 < s) (hs4 : s ≤ 1 / 4) (hm0 : 0 < m) :
    |Real.exp (-s * (m - 1) ^ 2) - Real.exp (-s * m ^ 2)
      - (Real.exp (-s * m ^ 2) - Real.exp (-s * (m + 1) ^ 2))|
      ≤ 18 * s * Real.exp (-(s * m ^ 2 / 4)) := by
  obtain ⟨y, hy⟩ : ∃ y, y = s * m ^ 2 := ⟨_, rfl⟩
  have hy0 : 0 < y := by rw [hy]; positivity
  have e1 : Real.exp (-s * (m - 1) ^ 2) - Real.exp (-s * m ^ 2)
      - (Real.exp (-s * m ^ 2) - Real.exp (-s * (m + 1) ^ 2))
      = 2 * Real.exp (-y) * (Real.exp (-s) * Real.cosh (2 * s * m) - 1) := by
    rw [Real.cosh_eq, hy, show -s * (m - 1) ^ 2 = -(s * m ^ 2) + (-s + 2 * s * m) by ring,
      show -s * (m + 1) ^ 2 = -(s * m ^ 2) + (-s + -(2 * s * m)) by ring, Real.exp_add,
      Real.exp_add, Real.exp_add, Real.exp_add, neg_mul]
    ring
  have h1 : Real.exp (-s) * Real.cosh (2 * s * m) - 1 ≤ 2 * s * y * Real.exp (y / 2) := by
    have h2 : Real.cosh (2 * s * m) ≤ Real.exp (2 * s * y) := by
      refine (Real.cosh_le_exp_half_sq _).trans (le_of_eq ?_)
      rw [hy]; congr 1; ring
    have h3 : Real.exp (2 * s * y) - 1 ≤ 2 * s * y * Real.exp (2 * s * y) := by
      have := Real.add_one_le_exp (-(2 * s * y))
      have h4 : Real.exp (-(2 * s * y)) * Real.exp (2 * s * y) = 1 := by
        rw [← Real.exp_add]; simp
      nlinarith [Real.exp_pos (2 * s * y)]
    have h5 : Real.exp (2 * s * y) ≤ Real.exp (y / 2) := Real.exp_le_exp.mpr (by nlinarith)
    have h6 : Real.exp (-s) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
    have h7 : 0 ≤ 2 * s * y := by positivity
    have h8 := mul_le_mul h6 h2 (Real.cosh_pos _).le zero_le_one
    nlinarith [mul_le_mul_of_nonneg_left h5 h7]
  have h2 : -s ≤ Real.exp (-s) * Real.cosh (2 * s * m) - 1 := by
    have h3 := Real.add_one_le_exp (-s)
    have h4 := mul_le_mul_of_nonneg_left (Real.one_le_cosh (2 * s * m)) (Real.exp_pos (-s)).le
    linarith
  have h3 : |Real.exp (-s) * Real.cosh (2 * s * m) - 1| ≤ s + 2 * s * y * Real.exp (y / 2) := by
    have h7 : 0 ≤ 2 * s * y * Real.exp (y / 2) := by positivity
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  -- compare with `e^{-y/4}`
  have h4 : Real.exp (-y) * (s + 2 * s * y * Real.exp (y / 2)) ≤ 9 * s * Real.exp (-(y / 4)) := by
    have a1 : Real.exp (-y) ≤ Real.exp (-(y / 4)) := Real.exp_le_exp.mpr (by linarith)
    have a2 : Real.exp (-y) * Real.exp (y / 2) = Real.exp (-(y / 4)) * Real.exp (-(y / 4)) := by
      rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    have a3 : y * Real.exp (-(y / 4)) ≤ 4 := by
      have := Real.add_one_le_exp (y / 4)
      have h5 : Real.exp (y / 4) * Real.exp (-(y / 4)) = 1 := by rw [← Real.exp_add]; simp
      nlinarith [Real.exp_pos (-(y / 4))]
    have a4 := mul_le_mul_of_nonneg_right a3 (Real.exp_pos (-(y / 4))).le
    calc _ = s * Real.exp (-y) + 2 * s * (y * (Real.exp (-y) * Real.exp (y / 2))) := by ring
      _ = s * Real.exp (-y) + 2 * s * (y * Real.exp (-(y / 4)) * Real.exp (-(y / 4))) := by
          rw [a2]; ring
      _ ≤ s * Real.exp (-(y / 4)) + 2 * s * (4 * Real.exp (-(y / 4))) :=
          add_le_add (mul_le_mul_of_nonneg_left a1 hs.le) (mul_le_mul_of_nonneg_left a4 (by positivity))
      _ = _ := by ring
  rw [e1, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.exp (-y)), ← hy]
  calc _ ≤ 2 * Real.exp (-y) * (s + 2 * s * y * Real.exp (y / 2)) :=
        mul_le_mul_of_nonneg_left h3 (by positivity)
    _ ≤ _ := by linarith

end MathlibExt.PoincareSphere
