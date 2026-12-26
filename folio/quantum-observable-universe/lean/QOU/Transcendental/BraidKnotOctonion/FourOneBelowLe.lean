/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# The region below the split point is negligible

With `A = N·e^{N V/2π}`, `V ≥ 19/10`, `N ≥ 10⁶`, `w ≤ N` and a gap `D ≥ N/14` between the split
point and the window:

  `w·(1 + A·e²·e^{−πD(D−1)/(√3N)}) ≤ 2A/N`.

The first part is `w ≤ N ≤ e^{NV/2π}` (`e^{0.3N} ≥ (0.3N)³/6 ≥ N²`); the second is
`e^{πD(D−1)/(√3N)} ≥ e^{N/150} ≥ (N/150)⁴/24 ≥ 8N²`. This is the below-region term of
`abs_kashaev_sub_oneOverN_cut` (with `V = VOL_4_1 ≈ 2.03`).

Archimedean step: T2 fourOneBelow_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem fourOneBelow_le {N : ℕ} {w V D : ℝ} (hN : (10 : ℝ) ^ 6 ≤ N) (hV : 19 / 10 ≤ V)
    (hw0 : 0 ≤ w) (hw : w ≤ N) (hD : (N : ℝ) / 14 ≤ D) :
    w * (1 + (N : ℝ) * Real.exp ((N : ℝ) * V / (2 * π)) * Real.exp 2
        * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ)))))
      ≤ 2 * ((N : ℝ) * Real.exp ((N : ℝ) * V / (2 * π))) / N := by
  have hp0 := Real.pi_pos
  have hp3 := Real.pi_gt_three
  have hp := Real.pi_lt_d2
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 7 / 4 := by nlinarith
  have hn0 : (0 : ℝ) < N := by linarith
  set X := Real.exp ((N : ℝ) * V / (2 * π)) with hX
  have hX0 : 0 < X := Real.exp_pos _
  -- `N² ≤ X`
  have hNX : (N : ℝ) ^ 2 ≤ X := by
    have hx : 3 / 10 * (N : ℝ) ≤ (N : ℝ) * V / (2 * π) := by
      rw [le_div_iff₀ (by positivity)]; nlinarith
    have h3 := Real.pow_div_factorial_le_exp (x := 3 / 10 * (N : ℝ)) (by positivity) 3
    have : (3 / 10 * (N : ℝ)) ^ 3 / (Nat.factorial 3) ≤ X :=
      h3.trans (Real.exp_le_exp.mpr hx)
    norm_num [Nat.factorial] at this
    nlinarith
  -- the Gaussian factor below the window
  have he2 : Real.exp 2 ≤ 8 := by
    have := Real.exp_one_lt_d9
    have h : Real.exp 2 = Real.exp 1 ^ 2 := by rw [← Real.exp_nat_mul]; norm_num
    rw [h]; nlinarith [Real.exp_pos 1]
  have hD1 : (N : ℝ) / 15 ≤ D - 1 := by linarith
  have hexp : (N : ℝ) / 150 ≤ π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ)) := by
    rw [le_div_iff₀ (by positivity)]
    have hDD : (N : ℝ) / 14 * ((N : ℝ) / 15) ≤ D * (D - 1) :=
      mul_le_mul hD hD1 (by positivity) (by linarith)
    have : (N : ℝ) / 150 * (Real.sqrt 3 * N) ≤ π * ((N : ℝ) / 14 * ((N : ℝ) / 15)) := by
      have h1 : (N : ℝ) / 150 * (Real.sqrt 3 * N) ≤ (N : ℝ) / 150 * (7 / 4 * N) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h3u hn0.le) (by positivity)
      have h2 : (3 : ℝ) * ((N : ℝ) / 14 * ((N : ℝ) / 15)) ≤ π * ((N : ℝ) / 14 * ((N : ℝ) / 15)) :=
        mul_le_mul_of_nonneg_right hp3.le (by positivity)
      nlinarith
    calc (N : ℝ) / 150 * (Real.sqrt 3 * N) ≤ π * ((N : ℝ) / 14 * ((N : ℝ) / 15)) := this
      _ ≤ π * (D * (D - 1)) := mul_le_mul_of_nonneg_left hDD hp0.le
      _ = π * D * (D - 1) := by ring
  have hbig : 8 * (N : ℝ) ^ 2 ≤ Real.exp (π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ))) := by
    have h4 := Real.pow_div_factorial_le_exp (x := (N : ℝ) / 150) (by positivity) 4
    have : ((N : ℝ) / 150) ^ 4 / (Nat.factorial 4) ≤ Real.exp (π * D * (D - 1) / (Real.sqrt 3 * N)) :=
      h4.trans (Real.exp_le_exp.mpr hexp)
    norm_num [Nat.factorial] at this
    have hN2 : (10 : ℝ) ^ 12 ≤ (N : ℝ) ^ 2 := by nlinarith
    nlinarith
  have hsmall : Real.exp 2 * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ))))
      ≤ 1 / (N : ℝ) ^ 2 := by
    rw [Real.exp_neg, ← div_eq_mul_inv, div_le_div_iff₀ (Real.exp_pos _) (by positivity)]
    nlinarith
  -- assemble
  have hwX : w ≤ X := by nlinarith
  have h2 : w * ((N : ℝ) * X * Real.exp 2 * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ)))))
      ≤ X := by
    have : (N : ℝ) * X * Real.exp 2 * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ))))
        ≤ (N : ℝ) * X * (1 / (N : ℝ) ^ 2) := by
      rw [mul_assoc ((N : ℝ) * X)]
      exact mul_le_mul_of_nonneg_left hsmall (by positivity)
    calc w * ((N : ℝ) * X * Real.exp 2 * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ)))))
        ≤ N * ((N : ℝ) * X * (1 / (N : ℝ) ^ 2)) :=
          mul_le_mul hw this (by positivity) (by positivity)
      _ = X := by field_simp
  calc w * (1 + (N : ℝ) * X * Real.exp 2 * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ)))))
      = w + w * ((N : ℝ) * X * Real.exp 2
          * Real.exp (-(π * D * (D - 1) / (Real.sqrt 3 * (N : ℝ))))) := by ring
    _ ≤ X + X := add_le_add hwX h2
    _ = 2 * ((N : ℝ) * X) / N := by field_simp; ring

end QOU.Knot.FigureEightVolume
