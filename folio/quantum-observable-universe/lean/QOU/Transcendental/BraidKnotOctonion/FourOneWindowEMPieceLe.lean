/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneD4ConstLe
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The Euler–Maclaurin piece of the 4₁ window model error is `≤ 46/N`

For `N ≥ 4`, `ε = π/N` and `12(W+1) ≤ N`: `(2W)·fourOneD4Const ε / 720 ≤ 46/N`
(`fourOneD4Const ε ≤ 20000ε²`, `π ≤ 63/20`, `2W ≤ N/6`).

Archimedean step: T2 fourOneWindowEMPiece_le
-/

namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt

theorem fourOneWindowEMPiece_le {N W : ℕ} (hN : 4 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    ((2 * W : ℕ) : ℝ) * fourOneD4Const (π / N) / 720 ≤ 46 / N := by
  have hp0 := Real.pi_pos
  have hp := Real.pi_lt_d2
  have hp' : π ≤ 63 / 20 := by linarith
  have hn4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  have hWn : 12 * ((W : ℝ) + 1) ≤ N := by exact_mod_cast hW
  have hε : 0 < π / N := by positivity
  have hε1 : π / N ≤ 1 := by rw [div_le_one hn0]; linarith
  have hD := fourOneD4Const_le hε hε1
  have hD0 : 0 ≤ fourOneD4Const (π / N) := by
    unfold fourOneD4Const
    refine Finset.sum_nonneg fun i _ => ?_
    have : 0 ≤ gaussD4H i := by unfold gaussD4H; split <;> norm_num
    positivity
  have hε2 : (π / N) ^ 2 ≤ (63 / 20) ^ 2 / (N : ℝ) ^ 2 := by
    rw [div_pow]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ hp0.le hp' 2) (by positivity)
  have hD' : fourOneD4Const (π / N) ≤ 20000 * ((63 / 20) ^ 2 / (N : ℝ) ^ 2) :=
    hD.trans (mul_le_mul_of_nonneg_left hε2 (by norm_num))
  have hcast : ((2 * W : ℕ) : ℝ) = 2 * W := by push_cast; ring
  rw [hcast]
  have hWle : (2 : ℝ) * W ≤ N / 6 := by linarith
  calc 2 * (W : ℝ) * fourOneD4Const (π / N) / 720
      ≤ ((N : ℝ) / 6) * (20000 * ((63 / 20) ^ 2 / (N : ℝ) ^ 2)) / 720 :=
        div_le_div_of_nonneg_right (mul_le_mul hWle hD' hD0 (by linarith)) (by norm_num)
    _ = (63 / 20) ^ 2 * 20000 / (6 * 720) / N := by
        rw [eq_div_iff hn0.ne']; field_simp
    _ ≤ 46 / N := div_le_div_of_nonneg_right (by norm_num) hn0.le

end QOU.Knot.FigureEightVolume
