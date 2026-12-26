/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowOneOverN
import QOU.Transcendental.BraidKnotOctonion.FourOneWindowEMPieceLe
import QOU.Transcendental.BraidKnotOctonion.FourOneWindowEndPieceLe
import QOU.Transcendental.BraidKnotOctonion.FourOneWindowMomentPieceLe
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The 4₁ window model error on a window `W ≳ √(N log N)` is `O(1/N)`

For `N ≥ 400`, `12(W+1) ≤ N`, `W ≥ 2` and `2N log N ≤ (W−1)²`, with `ε = π/N`:

  `fourOneWindowModelErr ε (5N/6) ⌊5N/6⌋ W ≤ 120/N`.

The Euler–Maclaurin piece is `(2W)·20000ε²/720 ≤ 46/N`; the endpoint piece is
`(23/2 + 250/12)·2e^{−a(W−1)²/2} ≤ 65·N^{−5}`; the moment errors are
`≤ ∑ 2·2(i+1)!·N^{i+1}·e^{−a(W−1)²} ≤ 141120·N^{7−10}`. Against the leading Gaussian mass
`√(π/a) ≍ √N` this is a relative `O(N^{−3/2})`.

Archimedean step: T2 fourOneWindowModelErr_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem fourOneWindowModelErr_le {N W : ℕ} (hN : 400 ≤ N) (hW : 12 * (W + 1) ≤ N) (hW2 : 2 ≤ W)
    (hlog : 2 * (N : ℝ) * Real.log N ≤ ((W : ℝ) - 1) ^ 2) :
    fourOneWindowModelErr (π / N) (5 * N / 6) (5 * N / 6) W ≤ 120 / N := by
  have hp0 := Real.pi_pos
  have hp3 := Real.pi_gt_three
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3l : 17 / 10 ≤ Real.sqrt 3 := by nlinarith
  have hn4 : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  have hWR : (2 : ℝ) ≤ W := by exact_mod_cast hW2
  have hWn : 12 * ((W : ℝ) + 1) ≤ N := by exact_mod_cast hW
  have hlogn : 0 ≤ Real.log N := Real.log_nonneg (by linarith)
  have hε : 0 < π / N := by positivity
  have hε1 : π / N ≤ 1 := by rw [div_le_one hn0]; linarith [Real.pi_lt_d2]
  have ha : 0 < Real.sqrt 3 * (π / N) := by positivity
  -- the window ends
  have hk : W ≤ 5 * N / 6 := by omega
  have h6a : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h6b : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have a1 : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h6a
  have a2 : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h6b
  have hαc : ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 = ((5 * N / 6 : ℕ) : ℝ) - W - 5 * N / 6 := by
    rw [Nat.cast_sub hk]
  have hβc : ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 + ((2 * W : ℕ) : ℝ)
      = ((5 * N / 6 : ℕ) : ℝ) - W - 5 * N / 6 + 2 * W := by
    rw [Nat.cast_sub hk]; push_cast; ring
  have hαL : (W : ℝ) - 1 ≤ -(((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6) := by rw [hαc]; linarith
  have hαU : -(((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6) ≤ (W : ℝ) + 1 := by rw [hαc]; linarith
  have hβL : (W : ℝ) - 1 ≤ ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 + ((2 * W : ℕ) : ℝ) := by
    rw [hβc]; linarith
  have hβU : ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 + ((2 * W : ℕ) : ℝ) ≤ (W : ℝ) + 1 := by
    rw [hβc]; linarith
  have T1 := fourOneWindowEMPiece_le (by omega : 4 ≤ N) hW
  clear h6a h6b hk hN hW hW2 hαc hβc
  -- decay of the Gaussian at the window ends
  have hpow : ∀ k : ℕ, Real.exp (-((k : ℝ) * Real.log N)) = (((N : ℝ)) ^ k)⁻¹ := by
    intro k
    rw [Real.exp_neg, Real.exp_nat_mul, Real.exp_log hn0]
  have haLw : 2 * Real.sqrt 3 * π * Real.log N ≤ Real.sqrt 3 * (π / N) * ((W : ℝ) - 1) ^ 2 := by
    have h1 : Real.sqrt 3 * (π / N) * (2 * N * Real.log N)
        ≤ Real.sqrt 3 * (π / N) * ((W : ℝ) - 1) ^ 2 := mul_le_mul_of_nonneg_left hlog ha.le
    have h2 : Real.sqrt 3 * (π / N) * (2 * N * Real.log N) = 2 * Real.sqrt 3 * π * Real.log N := by
      field_simp
    linarith
  have hc10 : 10 ≤ 2 * Real.sqrt 3 * π := by
    have := mul_le_mul h3l hp3.le (by norm_num) h3p.le
    linarith
  have h10 : 10 * Real.log N ≤ Real.sqrt 3 * (π / N) * ((W : ℝ) - 1) ^ 2 := by
    linarith [mul_le_mul_of_nonneg_right hc10 hlogn]
  have hex1 : Real.exp (-(Real.sqrt 3 * (π / N)) * ((W : ℝ) - 1) ^ 2) ≤ (((N : ℝ)) ^ 10)⁻¹ := by
    rw [← hpow]
    apply Real.exp_le_exp.mpr
    have hc : ((10 : ℕ) : ℝ) = 10 := by norm_num
    rw [hc]; linarith
  have hex2 : ∀ x : ℝ, (W : ℝ) - 1 ≤ |x| →
      Real.exp (-(Real.sqrt 3 * (π / N)) * x ^ 2 / 2) ≤ (((N : ℝ)) ^ 5)⁻¹ := by
    intro x hx
    rw [← hpow]
    apply Real.exp_le_exp.mpr
    have hx2 : ((W : ℝ) - 1) ^ 2 ≤ x ^ 2 := by
      rw [← sq_abs x]; exact pow_le_pow_left₀ (by linarith) hx 2
    have : Real.sqrt 3 * (π / N) * ((W : ℝ) - 1) ^ 2 ≤ Real.sqrt 3 * (π / N) * x ^ 2 :=
      mul_le_mul_of_nonneg_left hx2 ha.le
    have hc : ((5 : ℕ) : ℝ) = 5 := by norm_num
    rw [hc]; linarith
  have hα0 : ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 < 0 := by linarith
  have hβ0 : 0 < ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 + ((2 * W : ℕ) : ℝ) := by linarith
  have eα := hex2 _ (by rw [abs_of_neg hα0]; exact hαL)
  have eβ := hex2 _ (by rw [abs_of_pos hβ0]; exact hβL)
  have hM : 1 / (Real.sqrt 3 * (π / N)) ≤ N := by
    rw [div_le_iff₀ ha]
    have : Real.sqrt 3 * (π / N) * N = Real.sqrt 3 * π := by field_simp
    rw [mul_comm, this]
    have := mul_le_mul h3l hp3.le (by norm_num) h3p.le
    linarith
  have T2 := fourOneWindowEndPiece_le hε hε1 hn4 (Real.exp_pos _).le (Real.exp_pos _).le eα eβ
  have T3 := fourOneWindowMomentPiece_le hε hε1 hn4 (by linarith) hαL hαU hβL hβU (by linarith) hM
    hex1
  unfold fourOneWindowModelErr
  refine (add_le_add (add_le_add T1 T2) T3).trans ?_
  rw [div_add_div_same, div_add_div_same]
  exact div_le_div_of_nonneg_right (by norm_num) hn0.le

end QOU.Knot.FigureEightVolume
