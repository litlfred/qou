/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevOneOverNCut
import QOU.Transcendental.BraidKnotOctonion.FourOneTermSumAsymp
import QOU.Transcendental.BraidKnotOctonion.FourOneWindowModelErrLe
import QOU.Transcendental.BraidKnotOctonion.FourOneTailLe
import QOU.Transcendental.BraidKnotOctonion.FourOneBelowLe
import QOU.Transcendental.BraidKnotOctonion.SaddleWindowErrLe
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt
import QOU.Transcendental.MathlibExt.GaussPoly.GaussMassFactorLe
import QOU.Transcendental.BraidKnotOctonion.FourOneWideScaleLe

/-!
# The 4₁ Kashaev invariant to order `1/N` on a wide window

With `A = N e^{N·Vol/2π}`, `a = √3π/N`, `S = √(π/a)` (so `A·S = 3^{−1/4} N^{3/2} e^{N·Vol/2π}` is the
leading term), for `N ≥ 10⁶` and a window `W` with `12(W+1) ≤ N`, `2N log N ≤ (W−1)²` and the two
closed-form conditions of `abs_kashaev_sub_oneOverN_cut`:

  `|⟨4₁⟩_N − A·S·(1 + (11√3/108)·π/N)| ≤ A·S·(60000·(W+1)⁵/N⁴ + 10⁶/(N√N))`.

The term errors give `3S·(2e·E_b + 54000 r³)` (`sum_window_fourOneTermErr_le`,
`sum_fourOneTermCf_mul_gaussPowBound_le`, `gaussMassFactor_le`) with
`E_b ≤ 3300(W+1)⁵/N⁴ + 42/N²` (`saddleWindowErr_le`) and `r³ ≤ 5.2/(N√N)`; the window model error,
the tails and the region below the split point are `≤ 123A/N ≤ 163·A·S/(N√N)`.
With `W ≍ √(N log N)` the right side is `O(A·S·N^{−3/2}(log N)^{5/2})`.

Archimedean step: T2 abs_kashaev_sub_oneOverN_wide
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

set_option maxHeartbeats 1000000 in
theorem abs_kashaev_sub_oneOverN_wide {N W : ℕ} (hN : 10 ^ 6 ≤ N) (hW : 12 * (W + 1) ≤ N)
    (hW2 : 2 ≤ W) (hlog : 2 * (N : ℝ) * Real.log N ≤ ((W : ℝ) - 1) ^ 2)
    (hEbW : saddleWindowErr N W ≤ 1) (hRW : fourOneRBound N W ≤ 1) :
    |kashaev N
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.sqrt (π / (Real.sqrt 3 * (π / N)))
          * (60000 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 + 10 ^ 6 / ((N : ℝ) * Real.sqrt N)) := by
  have hGnn : ∀ a : ℝ, 0 < a → 0 ≤ Real.sqrt (π / (a / 2)) * (1 + 2 * Real.exp (-(π ^ 2 / (a / 2)))
      / (1 - Real.exp (-(π ^ 2 / (a / 2))))) := by
    intro a ha
    have h0 : 0 < π ^ 2 / (a / 2) := by have := Real.pi_pos; positivity
    have h1 := Real.exp_lt_exp.mpr (show -(π ^ 2 / (a / 2)) < 0 by linarith)
    rw [Real.exp_zero] at h1
    have h2 : 0 < 1 - Real.exp (-(π ^ 2 / (a / 2))) := by linarith
    have h3 := Real.exp_pos (-(π ^ 2 / (a / 2)))
    exact mul_nonneg (Real.sqrt_nonneg _) (by positivity)
  -- the split point `w = ⌈2N/3⌉`
  set w := (2 * N + 2) / 3 with hwdef
  have hw2 : 2 * N ≤ 3 * w := by omega
  have hwW : w ≤ 5 * N / 6 - W := by omega
  have hwN : w ≤ N := by omega
  have hDn : N ≤ 14 * (5 * N / 6 - w) := by omega
  have hcut := abs_kashaev_sub_oneOverN_cut (N := N) (W := W) (w := w) (by omega) (by omega) hW
    hw2 hwW hEbW hRW
  have hT1 := fourOneWindowModelErr_le (by omega : 400 ≤ N) hW hW2 hlog
  have hT2 := fourOneTail_le (by omega : 400 ≤ N) hW2 hlog
  -- real facts
  have hp0 := Real.pi_pos
  have hp3 := Real.pi_gt_three
  have hp := Real.pi_lt_d2
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 7 / 4 := by nlinarith
  have h3l : 17 / 10 ≤ Real.sqrt 3 := by nlinarith
  have hn6 : (10 : ℝ) ^ 6 ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  have hWn : (N : ℝ) ≤ ((W : ℝ) + 1) ^ 2 := by
    have hlogN : 1 ≤ Real.log N := by
      rw [Real.le_log_iff_exp_le hn0]
      have := Real.exp_one_lt_d9
      linarith
    have h1 : 2 * (N : ℝ) * 1 ≤ 2 * (N : ℝ) * Real.log N :=
      mul_le_mul_of_nonneg_left hlogN (by positivity)
    have hW0 : (0 : ℝ) ≤ W := Nat.cast_nonneg W
    have h2 : ((W : ℝ) - 1) ^ 2 ≤ ((W : ℝ) + 1) ^ 2 := by nlinarith
    linarith
  have hV : 19 / 10 ≤ VOL_4_1 := by
    have h := QOU.Knot.abs_VOL_4_1_sub_decimal_lt
    rw [abs_lt] at h
    have hD : VOL_4_1_decimal = (2029883212819307250042405108549 : ℝ) / 10 ^ 30 := rfl
    rw [hD] at h
    linarith [h.1]
  have hBelow := fourOneBelow_le (w := (w : ℝ)) (D := ((5 * N / 6 - w : ℕ) : ℝ)) hn6 hV
    (Nat.cast_nonneg _) (by exact_mod_cast hwN) (by
      have : (N : ℝ) ≤ 14 * ((5 * N / 6 - w : ℕ) : ℝ) := by exact_mod_cast hDn
      linarith)
  -- the term-error sum
  have hε : 0 < π / N := by positivity
  have hε1 : π / N ≤ 1 := by rw [div_le_one hn0]; linarith
  have hEb0 : 0 ≤ saddleWindowErr N W := by
    unfold saddleWindowErr; positivity
  have hTS := sum_window_fourOneTermErr_le hε hEb0 (5 * N / 6) (5 * N / 6 - W) (5 * N / 6 + W)
  have hCf := sum_fourOneTermCf_mul_gaussPowBound_le (Eb := saddleWindowErr N W) hε hε1
  have hG := gaussMassFactor_le (a := Real.sqrt 3 * (π / N)) (by positivity) (by
    rw [show Real.sqrt 3 * (π / N) = Real.sqrt 3 * π / N by ring, div_le_one hn0]
    have := mul_le_mul h3u hp.le hp0.le (by norm_num)
    linarith)
  have hSWE := saddleWindowErr_le (by omega : 0 < N) hWn
  clear hw2 hwW hwN hDn hN hW hW2 hEbW hRW
  -- name the pieces
  set X := Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) with hX
  set S := Real.sqrt (π / (Real.sqrt 3 * (π / N))) with hS
  set G' := Real.sqrt (π / (Real.sqrt 3 * (π / N) / 2)) * (1 + 2 * Real.exp (-(π ^ 2 / (Real.sqrt 3
      * (π / N) / 2))) / (1 - Real.exp (-(π ^ 2 / (Real.sqrt 3 * (π / N) / 2))))) with hG'
  set Eb := saddleWindowErr N W with hEb
  set r := Real.sqrt (Real.sqrt 3 * (π / N) / 2) with hr
  set Q := 1 / ((N : ℝ) * Real.sqrt N) with hQ
  set U := ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 with hU
  have hX0 : 0 < X := Real.exp_pos _
  obtain ⟨hinvN, hinvN2, hr3⟩ := fourOneWide_scale_le hn6
  rw [← hS, ← hQ] at hinvN
  rw [← hQ] at hinvN2
  rw [← hr, ← hQ] at hr3
  have hQ0 : 0 < Q := by rw [hQ]; positivity
  have hU0 : 0 ≤ U := by rw [hU]; positivity
  have hS0 : 0 ≤ S := by rw [hS]; exact Real.sqrt_nonneg _
  have hG0 : 0 ≤ G' := by rw [hG']; exact hGnn _ (by positivity)
  clear_value X S G' Eb r Q U
  -- the term-error sum
  have hsumG : ∑ j : Fin 15, fourOneTermCf (π / N) Eb j
        * (gaussPowBound (Real.sqrt 3 * (π / N) / 2) (fourOneTermPw j) * G')
      = (∑ j : Fin 15, fourOneTermCf (π / N) Eb j
          * gaussPowBound (Real.sqrt 3 * (π / N) / 2) (fourOneTermPw j)) * G' := by
    rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun j _ => by ring
  have he1 : Real.exp 1 ≤ 11 / 4 := by have := Real.exp_one_lt_d9; norm_num at this ⊢; linarith
  have hr0 : 0 ≤ r := by rw [hr]; exact Real.sqrt_nonneg _
  have hbr0 : 0 ≤ Real.exp 1 * (2 * Eb) + 54000 * r ^ 3 :=
    add_nonneg (mul_nonneg (Real.exp_pos 1).le (by linarith)) (by have := pow_nonneg hr0 3; linarith)
  have hT : ∑ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
        Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
          * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) Eb
      ≤ 3 * S * (Real.exp 1 * (2 * Eb) + 54000 * r ^ 3) := by
    refine hTS.trans ?_
    rw [hsumG]
    calc _ ≤ (Real.exp 1 * (2 * Eb) + 54000 * r ^ 3) * G' := mul_le_mul_of_nonneg_right hCf hG0
      _ ≤ (Real.exp 1 * (2 * Eb) + 54000 * r ^ 3) * (3 * S) := mul_le_mul_of_nonneg_left hG hbr0
      _ = _ := by ring
  have hbr : Real.exp 1 * (2 * Eb) + 54000 * r ^ 3
      ≤ (11 / 4) * 2 * (3300 * U + 42 * Q) + 54000 * (21 / 4 * Q) := by
    have hEb' : Eb ≤ 3300 * U + 42 * Q := by
      have : 3300 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 = 3300 * U := by rw [hU]; ring
      have h42 : 42 / (N : ℝ) ^ 2 ≤ 42 * Q := by
        rw [show 42 / (N : ℝ) ^ 2 = 42 * (1 / (N : ℝ) ^ 2) by ring]; linarith
      linarith
    have : Real.exp 1 * (2 * Eb) ≤ (11 / 4) * (2 * (3300 * U + 42 * Q)) :=
      mul_le_mul he1 (by linarith) (by positivity) (by norm_num)
    linarith
  -- assemble
  have hA : 0 ≤ (N : ℝ) * X := by positivity
  refine hcut.trans ?_
  have hE3 : (N : ℝ) * ((N : ℝ) * X * Real.exp 2)
        * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
          + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)))
      ≤ (N : ℝ) * X * (1 / N) := by
    calc _ = (N : ℝ) * X * ((N : ℝ) * Real.exp 2
          * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
          + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)))) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hT2 hA
  have hE2 : 2 * ((N : ℝ) * X) / N = (N : ℝ) * X * (2 * (1 / N)) := by ring
  rw [hE2] at hBelow
  have hmain : (N : ℝ) * X * ((∑ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
        Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
          * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) Eb)
        + fourOneWindowModelErr (π / N) (5 * N / 6) (5 * N / 6) W)
      ≤ (N : ℝ) * X * (3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q) + 54000 * (21 / 4 * Q))
          + 120 * (1 / N)) := by
    apply mul_le_mul_of_nonneg_left _ hA
    have h120 : fourOneWindowModelErr (π / N) (5 * N / 6) (5 * N / 6) W ≤ 120 * (1 / N) := by
      rw [show 120 * (1 / (N : ℝ)) = 120 / N by ring]; exact hT1
    have := mul_le_mul_of_nonneg_left hbr (by positivity : (0:ℝ) ≤ 3 * S)
    linarith
  -- everything against `A·S`
  have hfin : (N : ℝ) * X * (3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q)
        + 54000 * (21 / 4 * Q)) + 120 * (1 / N)) + (N : ℝ) * X * (2 * (1 / N))
        + (N : ℝ) * X * (1 / N)
      ≤ (N : ℝ) * X * S * (60000 * U + 10 ^ 6 * Q) := by
    have h1 : (N : ℝ) * X * (1 / N) ≤ (N : ℝ) * X * (4 / 3 * S * Q) :=
      mul_le_mul_of_nonneg_left hinvN hA
    have hSU : 0 ≤ S * U := mul_nonneg hS0 hU0
    have hSQ : 0 ≤ S * Q := mul_nonneg hS0 hQ0.le
    have key : 3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q) + 54000 * (21 / 4 * Q))
        + 123 * (4 / 3 * S * Q) ≤ S * (60000 * U + 10 ^ 6 * Q) := by nlinarith
    calc _ = (N : ℝ) * X * (3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q)
          + 54000 * (21 / 4 * Q))) + 123 * ((N : ℝ) * X * (1 / N)) := by ring
      _ ≤ (N : ℝ) * X * (3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q)
          + 54000 * (21 / 4 * Q))) + 123 * ((N : ℝ) * X * (4 / 3 * S * Q)) := by linarith
      _ = (N : ℝ) * X * (3 * S * ((11 / 4) * 2 * (3300 * U + 42 * Q)
          + 54000 * (21 / 4 * Q)) + 123 * (4 / 3 * S * Q)) := by ring
      _ ≤ (N : ℝ) * X * (S * (60000 * U + 10 ^ 6 * Q)) := mul_le_mul_of_nonneg_left key hA
      _ = _ := by ring
  have hgoal : (N : ℝ) * X * S * (60000 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4
        + 10 ^ 6 / ((N : ℝ) * Real.sqrt N)) = (N : ℝ) * X * S * (60000 * U + 10 ^ 6 * Q) := by
    rw [hU, hQ]; ring
  rw [hgoal]
  linarith

end QOU.Knot.FigureEightVolume
