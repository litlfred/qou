/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevQuarticSaddleWindow
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The saddle-expansion error on a wide window

If `N ≤ (W+1)²`, then `saddleWindowErr N W ≤ 3300·(W+1)⁵/N⁴ + 42/N²`: the quintic remainder
`25.6π⁴(W+1)⁵/N⁴` dominates, and the cubic and linear pieces are smaller once the window is at
least `√N` wide. With `W ≍ √(N log N)` this is `O(N^{−3/2}(log N)^{5/2})`.

Archimedean step: T2 saddleWindowErr_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem saddleWindowErr_le {N W : ℕ} (hN : 0 < N) (hNW : (N : ℝ) ≤ ((W : ℝ) + 1) ^ 2) :
    saddleWindowErr N W ≤ 3300 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 + 42 / (N : ℝ) ^ 2 := by
  have hp0 := Real.pi_pos
  have hp : π < 63 / 20 := by have := Real.pi_lt_d2; norm_num at this ⊢; linarith
  set n : ℝ := (N : ℝ) with hn
  set u : ℝ := (W : ℝ) + 1 with hu
  have hn0 : 0 < n := by rw [hn]; exact_mod_cast hN
  have hu1 : 1 ≤ u := by rw [hu]; have := (Nat.cast_nonneg W : (0:ℝ) ≤ W); linarith
  have hu0 : 0 < u := by linarith
  unfold saddleWindowErr
  rw [← hn, ← hu]
  have hπ4 : π ^ 4 ≤ (63 / 20) ^ 4 := by gcongr
  have hπ3 : π ^ 3 ≤ (63 / 20) ^ 3 := by gcongr
  have hπ2 : π ^ 2 ≤ (63 / 20) ^ 2 := by gcongr
  -- the three window terms against `u⁵/n⁴`
  have t2 : 2 * n / π * (1536 * (u * π / n) ^ 5 / 120) = 128 / 5 * π ^ 4 * (u ^ 5 / n ^ 4) := by
    field_simp; ring
  have t3 : 128 * (u * π / n) ^ 3 / 6 = 64 / 3 * π ^ 3 * (u ^ 3 / n ^ 3) := by field_simp; ring
  have t4 : π / (6 * n) * (16 * (u * π / n)) = 8 / 3 * π ^ 2 * (u / n ^ 2) := by field_simp; ring
  have r3 : u ^ 3 / n ^ 3 ≤ u ^ 5 / n ^ 4 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have : u ^ 3 * n ^ 4 = u ^ 3 * n ^ 3 * n := by ring
    have : u ^ 5 * n ^ 3 = u ^ 3 * n ^ 3 * u ^ 2 := by ring
    have h0 : 0 ≤ u ^ 3 * n ^ 3 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hNW h0]
  have r1 : u / n ^ 2 ≤ u ^ 5 / n ^ 4 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have hsq : n ^ 2 ≤ u ^ 4 := by
      have : n ^ 2 ≤ (u ^ 2) ^ 2 := pow_le_pow_left₀ hn0.le hNW 2
      calc n ^ 2 ≤ (u ^ 2) ^ 2 := this
        _ = u ^ 4 := by ring
    have h0 : 0 ≤ u * n ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hsq h0]
  rw [t2, t3, t4]
  have q0 : 0 ≤ u ^ 5 / n ^ 4 := by positivity
  have q3 : 0 ≤ u ^ 3 / n ^ 3 := by positivity
  have q1 : 0 ≤ u / n ^ 2 := by positivity
  have hdiv : 3300 * u ^ 5 / n ^ 4 = 3300 * (u ^ 5 / n ^ 4) := by ring
  rw [hdiv]
  nlinarith [mul_le_mul_of_nonneg_right hπ4 q0, mul_le_mul_of_nonneg_right hπ3 q3,
    mul_le_mul_of_nonneg_right hπ2 q1]

end QOU.Knot.FigureEightVolume
