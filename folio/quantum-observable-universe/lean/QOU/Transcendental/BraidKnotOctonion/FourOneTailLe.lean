/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# The Gaussian tails beyond a window `W ≳ √(N log N)`

For `N ≥ 400`, `W ≥ 2` and `2N log N ≤ (W−1)²`:

  `N·e²·(e^{−π(W+1)W/(√3N)} + e^{−√3π(W+1)W/N}) ≤ 1/N`,

since both exponents are at least `(2π/√3)·log N ≥ 3 log N`. These are the tail terms of
`abs_kashaev_sub_oneOverN_cut`.

Archimedean step: T2 fourOneTail_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem fourOneTail_le {N W : ℕ} (hN : 400 ≤ N) (hW2 : 2 ≤ W)
    (hlog : 2 * (N : ℝ) * Real.log N ≤ ((W : ℝ) - 1) ^ 2) :
    (N : ℝ) * Real.exp 2 * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
        + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))) ≤ 1 / N := by
  have hp0 := Real.pi_pos
  have hp3 := Real.pi_gt_three
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 2 := by nlinarith
  have h3l : 1 ≤ Real.sqrt 3 := by nlinarith
  have hn4 : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  have hWR : (2 : ℝ) ≤ W := by exact_mod_cast hW2
  have hlogn : 0 ≤ Real.log N := Real.log_nonneg (by linarith)
  have hWW : ((W : ℝ) - 1) ^ 2 ≤ ((W : ℝ) + 1) * W := by nlinarith
  have hbase : 3 * Real.log N ≤ π * ((W : ℝ) + 1) * W / (Real.sqrt 3 * N) := by
    rw [le_div_iff₀ (by positivity)]
    have h1 : 2 * (N : ℝ) * Real.log N ≤ ((W : ℝ) + 1) * W := hlog.trans hWW
    have h2 : 3 * Real.sqrt 3 ≤ 2 * π := by nlinarith
    have h3 : 0 ≤ (N : ℝ) * Real.log N := mul_nonneg hn0.le hlogn
    calc 3 * Real.log N * (Real.sqrt 3 * N) = (3 * Real.sqrt 3) * ((N : ℝ) * Real.log N) := by ring
      _ ≤ (2 * π) * ((N : ℝ) * Real.log N) := mul_le_mul_of_nonneg_right h2 h3
      _ = π * (2 * (N : ℝ) * Real.log N) := by ring
      _ ≤ π * (((W : ℝ) + 1) * W) := mul_le_mul_of_nonneg_left h1 hp0.le
      _ = _ := by ring
  have hsecond : π * ((W : ℝ) + 1) * W / (Real.sqrt 3 * N)
      ≤ Real.sqrt 3 * π * ((W : ℝ) + 1) * W / N := by
    rw [div_le_div_iff₀ (by positivity) hn0]
    have h0 : 0 ≤ π * ((W : ℝ) + 1) * W * N := by positivity
    have : π * ((W : ℝ) + 1) * W * N ≤ π * ((W : ℝ) + 1) * W * N * 3 := by linarith
    calc π * ((W : ℝ) + 1) * W * N ≤ π * ((W : ℝ) + 1) * W * N * 3 := this
      _ = Real.sqrt 3 * π * ((W : ℝ) + 1) * W * (Real.sqrt 3 * N) := by linear_combination (-(π * ((W : ℝ) + 1) * W * N)) * h3sq
  have hpow : Real.exp (-(3 * Real.log N)) = ((N : ℝ) ^ 3)⁻¹ := by
    rw [Real.exp_neg, show (3 : ℝ) * Real.log N = ((3 : ℕ) : ℝ) * Real.log N by norm_num,
      Real.exp_nat_mul, Real.exp_log hn0]
  have e1 : Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N))) ≤ ((N : ℝ) ^ 3)⁻¹ := by
    rw [← hpow]; exact Real.exp_le_exp.mpr (by linarith)
  have e2 : Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)) ≤ ((N : ℝ) ^ 3)⁻¹ := by
    rw [← hpow]; exact Real.exp_le_exp.mpr (by linarith)
  have he2 : Real.exp 2 ≤ 8 := by
    have := Real.exp_one_lt_d9
    have h : Real.exp 2 = Real.exp 1 ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
    rw [h]; nlinarith [Real.exp_pos 1]
  calc (N : ℝ) * Real.exp 2 * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
        + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)))
      ≤ (N : ℝ) * 8 * (((N : ℝ) ^ 3)⁻¹ + ((N : ℝ) ^ 3)⁻¹) := by
        apply mul_le_mul (mul_le_mul_of_nonneg_left he2 hn0.le) (add_le_add e1 e2)
          (by positivity) (by positivity)
    _ = 16 / (N : ℝ) ^ 2 := by field_simp; ring
    _ ≤ 1 / N := by
        rw [div_le_div_iff₀ (by positivity) hn0]
        nlinarith

end QOU.Knot.FigureEightVolume
