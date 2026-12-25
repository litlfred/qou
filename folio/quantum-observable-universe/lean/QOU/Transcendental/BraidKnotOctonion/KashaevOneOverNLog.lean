/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevOneOverNWide
import QOU.Transcendental.BraidKnotOctonion.FourOneLogWindowExists
import QOU.Transcendental.BraidKnotOctonion.FourOneLogRatesLe

/-!
# The 4₁ Kashaev invariant to order `1/N` with an explicit `N^{−3/2}(log N)^{5/2}` error

For every `N ≥ 10¹⁴`, with `A = N e^{N·Vol(4₁)/2π}` and `S = √(π/(√3·π/N))`,

  `|⟨4₁⟩_N − A·S·(1 + (11√3/108)·π/N)| ≤ A·S · 3·10⁶ · (log N)^{5/2} / N^{3/2}`

(`(log N)^{5/2}` written `(log N)²·√(log N)`). The window is `W = ⌈√(2N log N)⌉ + 1`
(`fourOneLogWindow_exists`); the side conditions and the rate come from `fourOneLog_rates_le`, and the
bound itself from `abs_kashaev_sub_oneOverN_wide`. No empirical input enters: every constant is a
closed-form bound proved in the import cone.

Archimedean step: T2 abs_kashaev_sub_oneOverN_log
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem abs_kashaev_sub_oneOverN_log {N : ℕ} (hN : 10 ^ 14 ≤ N) :
    |kashaev N
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.sqrt (π / (Real.sqrt 3 * (π / N)))
          * (3 * 10 ^ 6 * (Real.log N ^ 2 * Real.sqrt (Real.log N)) / ((N : ℝ) * Real.sqrt N)) := by
  obtain ⟨W, hW2, hW12, hlog, hV, hL1, hL8, hs8, hs56⟩ := fourOneLogWindow_exists hN
  obtain ⟨hR, hEb, hrate⟩ := fourOneLog_rates_le hV hL1 hL8 hs8 hs56
  have hn0 : (0 : ℝ) < N := by
    have : (10 : ℝ) ^ 14 ≤ N := by exact_mod_cast hN
    linarith
  have hNW : (N : ℝ) ≤ ((W : ℝ) + 1) ^ 2 := by
    have h1 : (N : ℝ) * 1 ≤ (N : ℝ) * Real.log N := mul_le_mul_of_nonneg_left hL1 hn0.le
    have hW0 : (0 : ℝ) ≤ W := Nat.cast_nonneg W
    have h2 : ((W : ℝ) - 1) ^ 2 ≤ ((W : ℝ) + 1) ^ 2 := by nlinarith
    linarith
  have hEbW : saddleWindowErr N W ≤ 1 :=
    (saddleWindowErr_le (by omega) hNW).trans hEb
  have hmain := abs_kashaev_sub_oneOverN_wide (by omega) hW12 hW2 hlog hEbW hR
  refine hmain.trans (mul_le_mul_of_nonneg_left hrate (by positivity))

end QOU.Knot.FigureEightVolume
