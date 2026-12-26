/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsPowMulExpLe
import QOU.Transcendental.MathlibExt.GaussPoly.HasDerivAtGaussPoly
import Mathlib.Tactic.IntervalCases

/-!
# Fourth derivatives of `y^i e^{−y²}`, `i ≤ 6`, bounded by numbers

`H_i = gaussDIter 1 (X^i) 4` is a Hermite-type polynomial with integer coefficients
(`16y⁴ − 48y² + 12` for `i = 0`, …, `16y¹⁰ − 240y⁸ + 1020y⁶ − 1320y⁴ + 360y²` for `i = 6`), and

  `|H_i(y) e^{−y²}| ≤ gaussD4H i`,  `gaussD4H = 92, 244, 500, 1386, 2784, 8400, 16800`,

from `|y|^j e^{−y²} ≤ gaussPowBound 1 j` term by term. With `gaussPoly_gaussDIter_X_pow_scale` this
bounds the fourth derivative of `x^i e^{−a x²}` by `a^{2−i/2}·gaussD4H i`, the Euler–Maclaurin
constant of the 4₁ `1/N` cut.

Archimedean step: T3 abs_gaussPoly_one_D4_X_pow_le
-/

namespace MathlibExt

open Real Polynomial

/-- The numeric bounds `sup_y |H_i(y) e^{−y²}| ≤ gaussD4H i` for `i ≤ 6`. -/
def gaussD4H : ℕ → ℝ
  | 0 => 92 | 1 => 244 | 2 => 500 | 3 => 1386 | 4 => 2784 | 5 => 8400 | 6 => 16800 | _ => 0

/-- The integer coefficients of `H_i`, `i ≤ 6`, by degree. -/
def gaussD4Coeff : ℕ → ℕ → ℝ
  | 0, 0 => 12 | 0, 2 => -48 | 0, 4 => 16
  | 1, 1 => 60 | 1, 3 => -80 | 1, 5 => 16
  | 2, 0 => -24 | 2, 2 => 156 | 2, 4 => -112 | 2, 6 => 16
  | 3, 1 => -120 | 3, 3 => 300 | 3, 5 => -144 | 3, 7 => 16
  | 4, 0 => 24 | 4, 2 => -336 | 4, 4 => 492 | 4, 6 => -176 | 4, 8 => 16
  | 5, 1 => 120 | 5, 3 => -720 | 5, 5 => 732 | 5, 7 => -208 | 5, 9 => 16
  | 6, 2 => 360 | 6, 4 => -1320 | 6, 6 => 1020 | 6, 8 => -240 | 6, 10 => 16
  | _, _ => 0

set_option maxHeartbeats 1600000 in
theorem abs_gaussPoly_one_D4_X_pow_le {i : ℕ} (hi : i ≤ 6) (y : ℝ) :
    |gaussPoly 1 (gaussDIter 1 (X ^ i) 4) y| ≤ gaussD4H i := by
  have heval : (gaussDIter 1 (X ^ i) 4).eval y
      = ∑ j ∈ Finset.range 11, gaussD4Coeff i j * y ^ j := by
    interval_cases i <;>
      simp [gaussDIter, gaussD, derivative_mul, Finset.sum_range_succ, gaussD4Coeff] <;> ring
  have gaussPowBound_one : ∀ j : ℕ, gaussPowBound 1 j = if j % 2 = 0 then ((j / 2).factorial : ℝ)
      else (((j / 2).factorial : ℝ) + ((j / 2 + 1).factorial : ℝ)) / 2 := by
    intro j; unfold gaussPowBound; simp
  have hsum : ∑ j ∈ Finset.range 11, |gaussD4Coeff i j| * gaussPowBound 1 j = gaussD4H i := by
    interval_cases i <;>
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, gaussD4Coeff, gaussPowBound_one,
        gaussD4H] <;>
      norm_num [Nat.factorial]
  rw [← hsum]
  unfold gaussPoly
  rw [heval, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, abs_mul, abs_pow, abs_of_pos (Real.exp_pos _), mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  have := abs_pow_mul_exp_le one_pos j y
  simpa using this

end MathlibExt
