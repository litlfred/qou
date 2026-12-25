/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingSolution.AbsCosAddSub

set_option autoImplicit false

/-!
# The oscillating approximate solution of a three-term recurrence: `abs_cos_taylor`
-/

namespace MathlibExt.ThreeTerm

theorem abs_cos_taylor (u d : ℝ) : |Real.cos (u + d) - Real.cos u + d * Real.sin u| ≤ 3 * d ^ 2 := by
  have h1 : Real.cos (u + d) - Real.cos u + d * Real.sin u =
      Real.cos u * (Real.cos d - 1) + Real.sin u * (d - Real.sin d) := by rw [Real.cos_add]; ring
  have h2 : |Real.cos d - 1| ≤ d ^ 2 / 2 := by
    rw [abs_le]; constructor <;> nlinarith [Real.one_sub_sq_div_two_le_cos (x := d), Real.cos_le_one d]
  have h3 : |d - Real.sin d| ≤ 2 * d ^ 2 := by
    rcases le_total |d| 1 with hd | hd
    · have := Real.sin_bound hd
      have h4 : |d| ^ 5 ≤ d ^ 2 := by
        have e : |d| ^ 5 = |d| ^ 3 * |d| ^ 2 := by ring
        rw [e, sq_abs]
        exact mul_le_of_le_one_left (sq_nonneg d) (pow_le_one₀ (abs_nonneg d) hd)
      have h5 : d ^ 2 ≤ 1 := by rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg d) hd
      have h6 : |d ^ 3| ≤ d ^ 2 := by
        rw [abs_pow, show (3 : ℕ) = 2 + 1 by norm_num, pow_succ, sq_abs]
        exact mul_le_of_le_one_right (sq_nonneg d) hd
      have h7 : d - Real.sin d = d ^ 3 / 6 - (Real.sin d - (d - d ^ 3 / 6)) := by ring
      rw [h7]
      refine (abs_sub _ _).trans ?_
      rw [abs_div, show |(6 : ℝ)| = 6 by norm_num]
      nlinarith [sq_nonneg d, h4, h6, this]
    · have h4 : |Real.sin d| ≤ |d| := Real.abs_sin_le_abs
      have h5 := Real.abs_sin_le_one d
      have h6 := sq_abs d
      rcases abs_cases d with ⟨h7, h8⟩ | ⟨h7, h8⟩ <;> rcases abs_le.1 h5 with ⟨h9, h10⟩ <;>
        rw [abs_le] <;> constructor <;> nlinarith [Real.sin_le (x := d), Real.sin_lt (x := -d)]
  rw [h1]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul]
  nlinarith [mul_le_mul (Real.abs_cos_le_one u) h2 (abs_nonneg _) zero_le_one,
    mul_le_mul (Real.abs_sin_le_one u) h3 (abs_nonneg _) zero_le_one, sq_nonneg d]

end MathlibExt.ThreeTerm
