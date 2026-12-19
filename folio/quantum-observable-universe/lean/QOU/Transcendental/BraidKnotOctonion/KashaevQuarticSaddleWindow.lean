/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevQuarticSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.LogKashaevErrLeWindowPrime
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.QuarterLeSin

/-!
# The saddle expansion on the window, with numbers

Stage 4 of the 4₁ `1/N` cut. On the window `k ∈ [⌊5N/6⌋ − W, ⌊5N/6⌋ + W]` with `12(W+1) ≤ N`,
every angle between `5π/6` and `kπ/N` lies in `[3π/4, 11π/12]`, where `sin ≥ 1/4`
(`quarter_le_sin`). So the derivative bounds of `abs_log_kashaevProd_sub_saddle_quartic` can be
taken as `M₅ = 1536`, `M₃ = 128`, `M = 16`, and `|kπ/N − 5π/6| ≤ (W+1)π/N`. The error of the
saddle expansion is then at most the closed form

  `saddleWindowErr N W = 42/N² + (2N/π)·1536·((W+1)π/N)⁵/120 + 128·((W+1)π/N)³/6
                          + (π/6N)·16·(W+1)π/N`,

uniformly on the window.

Archimedean step: T2 abs_log_kashaevProd_sub_saddle_quartic_window
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The uniform error of the saddle expansion on the window. -/
noncomputable def saddleWindowErr (N W : ℕ) : ℝ :=
  42 / (N : ℝ) ^ 2
    + (2 * (N : ℝ) / π) * (1536 * (((W : ℝ) + 1) * π / N) ^ 5 / 120)
    + 128 * (((W : ℝ) + 1) * π / N) ^ 3 / 6
    + (π / (6 * (N : ℝ))) * (16 * (((W : ℝ) + 1) * π / N))

theorem abs_log_kashaevProd_sub_saddle_quartic_window {N W k : ℕ} (hN : 12 ≤ N)
    (hW : 12 * (W + 1) ≤ N) (hk : k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W)) :
    |Real.log (kashaevProd N k)
        - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
            + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6))|
      ≤ saddleWindowErr N W := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk
  have hWk : W ≤ 5 * N / 6 := by omega
  -- the angle of `k` is in the window
  have hθ : 3 * π / 4 ≤ (k : ℝ) * π / N ∧ (k : ℝ) * π / N ≤ 11 * π / 12 := by
    refine window_mem' (by omega) hW ⟨?_, ?_⟩
    · apply div_le_div_of_nonneg_right _ hNpos.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk1) hpi.le
    · apply div_le_div_of_nonneg_right _ hNpos.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk2) hpi.le
  have hsub : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N),
      3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
    intro x hx
    rw [Set.mem_uIcc] at hx
    rcases hx with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> constructor <;> linarith [hθ.1, hθ.2]
  have hsin : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), 1 / 4 ≤ Real.sin x :=
    fun x hx => quarter_le_sin (hsub x hx).1 (hsub x hx).2
  have hmem : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), 0 < x ∧ x < π := by
    intro x hx; obtain ⟨h1, h2⟩ := hsub x hx; constructor <;> linarith
  have hM : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N), 1 / Real.sin x ^ 2 ≤ 16 := by
    intro x hx
    have hs := hsin x hx
    rw [div_le_iff₀ (by positivity)]; nlinarith
  have hM₃ : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N),
      |2 * Real.cos x / Real.sin x ^ 3| ≤ 128 := by
    intro x hx
    have hs := hsin x hx
    have hc := Real.abs_cos_le_one x
    rw [abs_div, abs_mul, abs_two, abs_of_pos (by positivity : (0:ℝ) < Real.sin x ^ 3),
      div_le_iff₀ (by positivity)]
    have : (1:ℝ) / 64 ≤ Real.sin x ^ 3 := by
      have := pow_le_pow_left₀ (by norm_num) hs 3; norm_num at this ⊢; linarith
    nlinarith
  have hM₅ : ∀ x ∈ Set.uIcc (5 * π / 6) ((k : ℝ) * π / N),
      |2 * (Real.sin x ^ 2 + 3 * Real.cos x ^ 2) / Real.sin x ^ 4| ≤ 1536 := by
    intro x hx
    have hs := hsin x hx
    have hsc := Real.sin_sq_add_cos_sq x
    rw [abs_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
    have : (1:ℝ) / 256 ≤ Real.sin x ^ 4 := by
      have := pow_le_pow_left₀ (by norm_num) hs 4; norm_num at this ⊢; linarith
    nlinarith [sq_nonneg (Real.sin x), sq_nonneg (Real.cos x)]
  have h := abs_log_kashaevProd_sub_saddle_quartic (N := N) (k := k) (by omega) (by omega)
    (by omega) hmem hM₅ hM₃ hM
  -- the offset is at most `(W+1)π/N`
  have hx : |(k : ℝ) * π / N - 5 * π / 6| ≤ ((W : ℝ) + 1) * π / N := by
    have h6a : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
    have h6b : 5 * N < 6 * (5 * N / 6) + 6 := by omega
    have a1 : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h6a
    have a2 : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h6b
    have b1 : ((5 * N / 6 - W : ℕ) : ℝ) ≤ k := by exact_mod_cast hk1
    have b2 : (k : ℝ) ≤ ((5 * N / 6 + W : ℕ) : ℝ) := by exact_mod_cast hk2
    rw [Nat.cast_sub hWk] at b1; push_cast at b2
    have heq : (k : ℝ) * π / N - 5 * π / 6 = π / N * ((k : ℝ) - 5 * N / 6) := by
      field_simp
    rw [heq, abs_mul, abs_of_pos (div_pos hpi hNpos)]
    have : |(k : ℝ) - 5 * N / 6| ≤ (W : ℝ) + 1 := by
      rw [abs_le]; constructor <;> linarith
    calc π / N * |(k : ℝ) - 5 * N / 6| ≤ π / N * ((W : ℝ) + 1) :=
          mul_le_mul_of_nonneg_left this (div_pos hpi hNpos).le
      _ = _ := by ring
  have hx0 := abs_nonneg ((k : ℝ) * π / N - 5 * π / 6)
  have e0 := logKashaevErr_le_window' hN hW hk
  have p5 := pow_le_pow_left₀ hx0 hx 5
  have p3 := pow_le_pow_left₀ hx0 hx 3
  unfold saddleWindowErr
  have hc : (0:ℝ) ≤ 2 * (N : ℝ) / π := by positivity
  have hc' : (0:ℝ) ≤ π / (6 * (N : ℝ)) := by positivity
  have t5 : (2 * (N : ℝ) / π) * (1536 * |(k : ℝ) * π / N - 5 * π / 6| ^ 5 / 120)
      ≤ (2 * (N : ℝ) / π) * (1536 * (((W : ℝ) + 1) * π / N) ^ 5 / 120) := by gcongr
  have t3 : 128 * |(k : ℝ) * π / N - 5 * π / 6| ^ 3 / 6
      ≤ 128 * (((W : ℝ) + 1) * π / N) ^ 3 / 6 := by gcongr
  have t1 : (π / (6 * (N : ℝ))) * (16 * |(k : ℝ) * π / N - 5 * π / 6|)
      ≤ (π / (6 * (N : ℝ))) * (16 * (((W : ℝ) + 1) * π / N)) := by gcongr
  linarith

end QOU.Knot.FigureEightVolume
