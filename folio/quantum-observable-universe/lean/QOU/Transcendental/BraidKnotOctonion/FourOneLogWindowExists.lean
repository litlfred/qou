/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# A window of width `≍ √(N log N)` for the 4₁ bound

For `N ≥ 10¹⁴`, with `L = log N` and `s = N^{1/8}` (written `√√√N`), the window
`W = ⌈√(2NL)⌉ + 1` satisfies `2 ≤ W`, `12(W+1) ≤ N`, `2NL ≤ (W−1)²` and `(W+1)² ≤ 4NL`; moreover
`1 ≤ L ≤ 8s` and `s⁸ = N`, `56 ≤ s`.

Archimedean step: T2 fourOneLogWindow_exists
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem fourOneLogWindow_exists {N : ℕ} (hN : 10 ^ 14 ≤ N) :
    ∃ W : ℕ, 2 ≤ W ∧ 12 * (W + 1) ≤ N
      ∧ 2 * (N : ℝ) * Real.log N ≤ ((W : ℝ) - 1) ^ 2
      ∧ ((W : ℝ) + 1) ^ 2 ≤ 4 * (N : ℝ) * Real.log N
      ∧ 1 ≤ Real.log N
      ∧ Real.log N ≤ 8 * Real.sqrt (Real.sqrt (Real.sqrt N))
      ∧ Real.sqrt (Real.sqrt (Real.sqrt N)) ^ 8 = N
      ∧ 56 ≤ Real.sqrt (Real.sqrt (Real.sqrt N)) := by
  have hn : (10 : ℝ) ^ 14 ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  set n : ℝ := (N : ℝ) with hndef
  set s := Real.sqrt (Real.sqrt (Real.sqrt n)) with hs
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs8 : s ^ 8 = n := by
    have h1 : Real.sqrt n ^ 2 = n := Real.sq_sqrt hn0.le
    have h2 : Real.sqrt (Real.sqrt n) ^ 2 = Real.sqrt n := Real.sq_sqrt (Real.sqrt_nonneg _)
    have h3 : s ^ 2 = Real.sqrt (Real.sqrt n) := Real.sq_sqrt (Real.sqrt_nonneg _)
    calc s ^ 8 = ((s ^ 2) ^ 2) ^ 2 := by ring
      _ = n := by rw [h3, h2, h1]
  have hs56 : 56 ≤ s := by
    by_contra h
    push_neg at h
    have : s ^ 8 < 56 ^ 8 := pow_lt_pow_left₀ h hs0 (by norm_num)
    rw [hs8] at this; norm_num at this; linarith
  have hspos : 0 < s := by linarith
  set L := Real.log n with hL
  have hL1 : 1 ≤ L := by
    rw [hL, Real.le_log_iff_exp_le hn0]
    have := Real.exp_one_lt_d9; linarith
  have hL8 : L ≤ 8 * s := by
    have : L = 8 * Real.log s := by rw [hL, ← hs8, Real.log_pow]; norm_num
    rw [this]
    have := Real.log_le_sub_one_of_pos hspos
    linarith
  set R := Real.sqrt (2 * n * L) with hR
  have hR2 : R ^ 2 = 2 * n * L := Real.sq_sqrt (by positivity)
  have hR0 : 0 ≤ R := Real.sqrt_nonneg _
  have hR8 : 8 ≤ R := by
    nlinarith
  refine ⟨⌈R⌉₊ + 1, by
    have : 1 ≤ ⌈R⌉₊ := Nat.one_le_iff_ne_zero.mpr (by
      intro h; rw [Nat.ceil_eq_zero] at h; linarith)
    omega, ?_, ?_, ?_, hL1, hL8, hs8, hs56⟩
  · have hc : (⌈R⌉₊ : ℝ) < R + 1 := Nat.ceil_lt_add_one hR0
    have hV : (((⌈R⌉₊ + 1 : ℕ) : ℝ) + 1) ^ 2 ≤ 4 * n * L := by
      push_cast
      have h0 : 0 ≤ (⌈R⌉₊ : ℝ) + 1 + 1 := by positivity
      have : (⌈R⌉₊ : ℝ) + 1 + 1 ≤ R + 3 := by linarith
      nlinarith
    have h144 : (12 * (((⌈R⌉₊ + 1 : ℕ) : ℝ) + 1)) ^ 2 ≤ n ^ 2 := by
      have hn2 : 144 * (4 * n * (8 * s)) ≤ n ^ 2 := by
        rw [← hs8]
        have : s ^ 7 ≥ 56 ^ 6 * s := by
          have : s ^ 6 ≥ 56 ^ 6 := pow_le_pow_left₀ (by norm_num) hs56 6
          nlinarith
        nlinarith
      have : 4 * n * L ≤ 4 * n * (8 * s) := by nlinarith
      nlinarith
    have h12 : 12 * (((⌈R⌉₊ + 1 : ℕ) : ℝ) + 1) ≤ n :=
      (pow_le_pow_iff_left₀ (by positivity) hn0.le (by norm_num)).mp h144
    have : ((12 * (⌈R⌉₊ + 1 + 1) : ℕ) : ℝ) ≤ (N : ℝ) := by push_cast at h12 ⊢; linarith
    exact_mod_cast this
  · push_cast
    have : R ≤ (⌈R⌉₊ : ℝ) := Nat.le_ceil R
    nlinarith
  · have hc : (⌈R⌉₊ : ℝ) < R + 1 := Nat.ceil_lt_add_one hR0
    push_cast
    have h0 : 0 ≤ (⌈R⌉₊ : ℝ) + 1 + 1 := by positivity
    have : (⌈R⌉₊ : ℝ) + 1 + 1 ≤ R + 3 := by linarith
    nlinarith

end QOU.Knot.FigureEightVolume
