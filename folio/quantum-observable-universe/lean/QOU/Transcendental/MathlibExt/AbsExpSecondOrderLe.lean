/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Exponential

/-!
# The exponential to second order, with a split exponent and a perturbation

For `R = R₁ + R₂` with `|R| ≤ 1` and `|E| ≤ 1`:

  `|e^{R+E} − (1 + R₁ + R₂ + R₁²/2)| ≤ e·2|E| + (2/9)|R|³ + |R₁||R₂| + R₂²/2`.

`R₁` is the part of the exponent that is first order on the Gaussian scale, `R₂` the second-order
part, `E` an error term. The three pieces are `e^R(e^E − 1)`, the cubic Taylor remainder of
`exp` (`Real.exp_bound`, `n = 3`), and `(R² − R₁²)/2 = R₁R₂ + R₂²/2`. Used for the window terms of
the 4₁ `1/N` cut (stage 4).

Archimedean step: T1 abs_exp_second_order_le
-/

namespace MathlibExt

open Real

theorem abs_exp_second_order_le {R₁ R₂ E : ℝ} (hR : |R₁ + R₂| ≤ 1) (hE : |E| ≤ 1) :
    |Real.exp (R₁ + R₂ + E) - (1 + R₁ + R₂ + R₁ ^ 2 / 2)|
      ≤ Real.exp 1 * (2 * |E|) + 2 / 9 * |R₁ + R₂| ^ 3 + |R₁| * |R₂| + R₂ ^ 2 / 2 := by
  set R := R₁ + R₂ with hRdef
  have h3 := Real.exp_bound hR (n := 3) (by norm_num)
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h3
  norm_num [Nat.factorial] at h3
  have hE1 := Real.abs_exp_sub_one_le hE
  have heR : Real.exp R ≤ Real.exp 1 := Real.exp_le_exp.mpr (le_of_abs_le hR)
  have hsplit : Real.exp (R + E) - (1 + R₁ + R₂ + R₁ ^ 2 / 2)
      = Real.exp R * (Real.exp E - 1) + (Real.exp R - (1 + R + R ^ 2 / 2))
        + (R₁ * R₂ + R₂ ^ 2 / 2) := by
    rw [Real.exp_add, hRdef]; ring
  rw [hsplit]
  have hA : |Real.exp R * (Real.exp E - 1)| ≤ Real.exp 1 * (2 * |E|) := by
    rw [abs_mul, abs_of_pos (Real.exp_pos _)]
    exact mul_le_mul heR hE1 (abs_nonneg _) (Real.exp_pos _).le
  have hB : |Real.exp R - (1 + R + R ^ 2 / 2)| ≤ 2 / 9 * |R| ^ 3 := by
    linarith [h3]
  have hC : |R₁ * R₂ + R₂ ^ 2 / 2| ≤ |R₁| * |R₂| + R₂ ^ 2 / 2 := by
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ R₂ ^ 2 / 2)]
  calc _ ≤ |Real.exp R * (Real.exp E - 1)| + |Real.exp R - (1 + R + R ^ 2 / 2)|
        + |R₁ * R₂ + R₂ ^ 2 / 2| :=
        (abs_add_le _ _).trans (add_le_add_right (abs_add_le _ _) _)
    _ ≤ _ := by linarith

end MathlibExt
