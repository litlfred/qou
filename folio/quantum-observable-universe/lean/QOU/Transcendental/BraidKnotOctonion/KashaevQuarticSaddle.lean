/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevQuarticAt
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.PeakMainEqVol

/-!
# The Kashaev term to quartic order about the exact saddle `5π/6`

Stage 4 of the 4₁ `1/N` cut. `abs_log_kashaevProd_sub_quartic_at` at `θ₀ = 5π/6`, where
`sin = 1/2`, `cos = −√3/2`, `2 sin = 1`. The tilt `log(2 sin θ₀)` vanishes and the model becomes
the stage-1 polynomial (`Core/FourOneOneOverNModel`, `modelCoeffs`): with `x = kπ/N − 5π/6`,

  `log g_k ≈ N·Vol(4₁)/2π + log N − √3π/(6N)
             − (2N/π)(√3x²/2 + 2x³/3 + √3x⁴/3) − √3x − 2x²`.

In `ε = π/N` and `d = x/ε = k − 5N/6` this is `−√3εd² − (4/3)ε²d³ − (2√3/3)ε³d⁴ − √3εd − 2ε²d²
− (√3/6)ε`, which is `modelCoeffs` read in that order.

Archimedean step: T2 abs_log_kashaevProd_sub_saddle_quartic
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The saddle-centred quartic model of `log g_k − (N·Vol/2π + log N)`, in `x = kπ/N − 5π/6`. -/
noncomputable def saddleQuarticPoly (N : ℕ) (x : ℝ) : ℝ :=
  -(2 * (N : ℝ) / π) * (Real.sqrt 3 / 2 * x ^ 2 + 2 / 3 * x ^ 3 + Real.sqrt 3 / 3 * x ^ 4)
    + (-(Real.sqrt 3) * x - 2 * x ^ 2) - Real.sqrt 3 * π / (6 * (N : ℝ))

/-- **`log g_k` about the exact saddle.** -/
theorem abs_log_kashaevProd_sub_saddle_quartic {N k : ℕ} (hk : 1 ≤ k) (hkN : k < N)
    (hN : 4 ≤ N) {M₅ M₃ M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), 0 < x ∧ x < π)
    (hM₅ : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N),
      |2 * (Real.sin x ^ 2 + 3 * Real.cos x ^ 2) / Real.sin x ^ 4| ≤ M₅)
    (hM₃ : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), |2 * Real.cos x / Real.sin x ^ 3| ≤ M₃)
    (hM : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), 1 / Real.sin x ^ 2 ≤ M) :
    |Real.log (kashaevProd N k)
        - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
            + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6))|
      ≤ logKashaevErr N k
        + (2 * (N : ℝ) / π) * (M₅ * |(k : ℝ) * π / N - 5 * π / 6| ^ 5 / 120)
        + M₃ * |(k : ℝ) * π / N - 5 * π / 6| ^ 3 / 6
        + (π / (6 * (N : ℝ))) * (M * |(k : ℝ) * π / N - 5 * π / 6|) := by
  have h := abs_log_kashaevProd_sub_quartic_at hk hkN hN hmem hM₅ hM₃ hM
  have hs : Real.sin (5 * π / 6) = 1 / 2 := by
    rw [show 5 * π / 6 = π - π / 6 by ring, Real.sin_pi_sub, Real.sin_pi_div_six]
  have hc : Real.cos (5 * π / 6) = -(Real.sqrt 3 / 2) := by
    rw [show 5 * π / 6 = π - π / 6 by ring, Real.cos_pi_sub, Real.cos_pi_div_six]
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hmodel : logKashaevMainAt N (5 * π / 6)
        + ratioQuarticPoly (5 * π / 6) ((k : ℝ) * π / N - 5 * π / 6) N
      = (N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
        + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6) := by
    have hvol := peak_main_eq_vol N
    unfold logKashaevMainAt ratioQuarticPoly saddleQuarticPoly
    rw [hs, hc, show 2 * (N : ℝ) * (1 / 2) = N by ring, show (2 : ℝ) * (1 / 2) = 1 by ring,
      Real.log_one]
    rw [← hvol]
    field_simp
    ring_nf
  rw [← hmodel]
  exact h

end QOU.Knot.FigureEightVolume
