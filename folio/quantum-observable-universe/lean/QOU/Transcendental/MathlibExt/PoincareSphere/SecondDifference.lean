/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Analysis.PSeries
import QOU.Transcendental.MathlibExt.PoincareSphere.SecondDifferencePoint

/-!
# The second differences of `e^{-s n²}` are small in the mean

For `0 < s ≤ 1/4` and `φ n = e^{-s n²}` the sum `∑_n |φ n - 2 φ (n + 1) + φ (n + 2)|` is at most a
constant times `s^{1/4}`. (It is of order `s^{1/2}`; the weaker bound is enough for a limit.)

With `m = n + 1` the second difference is at most `18 s e^{-s m²/4}` (`abs_second_difference_le`), and
`e^{-y} ≤ y^{-3/4}` for `y > 0`; the series `∑ m^{-3/2}` converges.

Archimedean step: T3 sum_second_difference_le (bounds for the exponential function).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

/-- The absolute second differences of `e^{-s n²}` have sum at most `B s^{1/4}`. -/
theorem sum_second_difference_le : ∃ B : ℝ, 0 ≤ B ∧ ∀ s : ℝ, 0 < s → s ≤ 1 / 4 → ∀ M : ℕ,
    ∑ n ∈ Finset.range M, |Real.exp (-s * (n : ℝ) ^ 2) - Real.exp (-s * ((n + 1 : ℕ) : ℝ) ^ 2)
      - (Real.exp (-s * ((n + 1 : ℕ) : ℝ) ^ 2) - Real.exp (-s * ((n + 1 + 1 : ℕ) : ℝ) ^ 2))|
      ≤ B * s ^ (1 / 4 : ℝ) := by
  have hsum : Summable fun n : ℕ => (((n + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ))⁻¹ :=
    (summable_nat_add_iff 1).mpr (Real.summable_nat_rpow_inv.mpr (by norm_num))
  refine ⟨18 * (4 : ℝ) ^ (3 / 4 : ℝ) * ∑' n : ℕ, (((n + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ))⁻¹,
    by positivity, fun s hs hs4 M => ?_⟩
  have key : ∀ n : ℕ, |Real.exp (-s * (n : ℝ) ^ 2) - Real.exp (-s * ((n + 1 : ℕ) : ℝ) ^ 2)
      - (Real.exp (-s * ((n + 1 : ℕ) : ℝ) ^ 2) - Real.exp (-s * ((n + 1 + 1 : ℕ) : ℝ) ^ 2))|
      ≤ 18 * (4 : ℝ) ^ (3 / 4 : ℝ) * s ^ (1 / 4 : ℝ) * (((n + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ))⁻¹ := by
    intro n
    obtain ⟨m, hm⟩ : ∃ m : ℝ, m = ((n + 1 : ℕ) : ℝ) := ⟨_, rfl⟩
    have hm0 : 0 < m := by rw [hm]; positivity
    have hn : (n : ℝ) = m - 1 := by rw [hm]; push_cast; ring
    have hn2 : ((n + 1 + 1 : ℕ) : ℝ) = m + 1 := by rw [hm]; push_cast; ring
    rw [← hm, hn2, hn]
    obtain ⟨y, hy⟩ : ∃ y, y = s * m ^ 2 := ⟨_, rfl⟩
    have hy0 : 0 < y := by rw [hy]; positivity
    have hpt := abs_second_difference_le hs hs4 hm0
    rw [← hy] at hpt
    have h5 : Real.exp (-(y / 4)) ≤ (4 : ℝ) ^ (3 / 4 : ℝ) * (s ^ (3 / 4 : ℝ))⁻¹ *
        (m ^ (3 / 2 : ℝ))⁻¹ := by
      have b1 : (y / 4) ^ (3 / 4 : ℝ) ≤ Real.exp (y / 4) := by
        have b2 : (y / 4) ^ (3 / 4 : ℝ) ≤ (y / 4 + 1) ^ (1 : ℝ) :=
          (Real.rpow_le_rpow (by positivity) (by linarith) (by norm_num)).trans
            (Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num))
        rw [Real.rpow_one] at b2
        exact b2.trans (Real.add_one_le_exp _)
      have b3 : (y / 4) ^ (3 / 4 : ℝ) = s ^ (3 / 4 : ℝ) * m ^ (3 / 2 : ℝ) / 4 ^ (3 / 4 : ℝ) := by
        rw [Real.div_rpow hy0.le (by norm_num), hy, Real.mul_rpow hs.le (by positivity),
          ← Real.rpow_natCast m 2, ← Real.rpow_mul hm0.le]
        norm_num
      have b4 : 0 < (y / 4) ^ (3 / 4 : ℝ) := by positivity
      rw [Real.exp_neg]
      refine (inv_anti₀ b4 b1).trans (le_of_eq ?_)
      rw [b3, inv_div, div_eq_mul_inv, mul_inv]
      ring
    have h6 : s * (s ^ (3 / 4 : ℝ))⁻¹ = s ^ (1 / 4 : ℝ) := by
      rw [← Real.rpow_neg hs.le]
      nth_rewrite 1 [← Real.rpow_one s]
      rw [← Real.rpow_add hs]
      norm_num
    calc _ ≤ _ := hpt
      _ ≤ 18 * s * ((4 : ℝ) ^ (3 / 4 : ℝ) * (s ^ (3 / 4 : ℝ))⁻¹ * (m ^ (3 / 2 : ℝ))⁻¹) :=
          mul_le_mul_of_nonneg_left h5 (by positivity)
      _ = _ := by rw [← h6]; ring
  calc _ ≤ ∑ n ∈ Finset.range M,
        18 * (4 : ℝ) ^ (3 / 4 : ℝ) * s ^ (1 / 4 : ℝ) * (((n + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ))⁻¹ :=
        Finset.sum_le_sum fun n _ => key n
    _ ≤ 18 * (4 : ℝ) ^ (3 / 4 : ℝ) * s ^ (1 / 4 : ℝ) *
        ∑' n : ℕ, (((n + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ))⁻¹ := by
        rw [← Finset.mul_sum]
        exact mul_le_mul_of_nonneg_left (hsum.sum_le_tsum _ fun n _ => by positivity) (by positivity)
    _ = _ := by ring

end MathlibExt.PoincareSphere
