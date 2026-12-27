/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevOneOverNLog

/-!
# The remainder of the 4₁ volume limit to second order, with an explicit error

For `N ≥ 10¹⁴`,

  `(2π/N)·log⟨4₁⟩_N − Vol(4₁) = 3π·log N/N − π·log 3/(2N) + 11√3π²/(54N²) + ρ_N`,
  `|ρ_N| ≤ (2π/N) · 4·10⁶ · (log N)^{5/2}/N^{3/2}`

(`(log N)^{5/2}` written `(log N)²·√(log N)`). It is the logarithm of
`abs_kashaev_sub_oneOverN_log`: with `u = ω₁/N + E_N` one has `|log(1+u) − u| ≤ 2u²` for
`|u| ≤ 1/2`, and `2u²` is at most a third of the error already there.

Archimedean step: T2 abs_log_kashaev_remainder_second_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

set_option maxHeartbeats 1000000 in
theorem abs_log_kashaev_remainder_second_le {N : ℕ} (hN : 10 ^ 14 ≤ N) :
    |2 * π / N * Real.log (kashaev N) - VOL_4_1
        - (3 * π * Real.log N / N - π * Real.log 3 / (2 * N) + 11 * Real.sqrt 3 * π ^ 2 / (54 * (N : ℝ) ^ 2))|
      ≤ 2 * π / N * (4 * 10 ^ 6 * (Real.log N ^ 2 * Real.sqrt (Real.log N)) / ((N : ℝ) * Real.sqrt N)) := by
  have h := abs_kashaev_sub_oneOverN_log hN
  obtain ⟨-, -, -, -, -, hL1, hL8, hs8, hs56⟩ := fourOneLogWindow_exists hN
  have hp0 := Real.pi_pos
  have hn : (10 : ℝ) ^ 14 ≤ N := by exact_mod_cast hN
  have hn0 : (0 : ℝ) < N := by linarith
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3u : Real.sqrt 3 ≤ 7 / 4 := by nlinarith
  set n : ℝ := (N : ℝ) with hndef
  set L := Real.log n with hL
  set s := Real.sqrt (Real.sqrt (Real.sqrt n)) with hs
  set x := 11 * Real.sqrt 3 / 108 * (π / n) with hx
  set M := L ^ 2 * Real.sqrt L with hM
  set Q := 1 / (n * Real.sqrt n) with hQ
  set P := n * Real.exp (n * VOL_4_1 / (2 * π)) * Real.sqrt (π / (Real.sqrt 3 * (π / n))) with hP
  have hR : 0 < π / (Real.sqrt 3 * (π / n)) := by positivity
  have hP0 : 0 < P := by rw [hP]; positivity
  -- the logarithm of the leading term
  have hlogP : Real.log P = 3 / 2 * L + n * VOL_4_1 / (2 * π) - 1 / 4 * Real.log 3 := by
    have hq : π / (Real.sqrt 3 * (π / n)) = n / Real.sqrt 3 := by field_simp
    rw [hP, hq, Real.log_mul (by positivity) (by positivity), Real.log_mul hn0.ne' (Real.exp_pos _).ne',
      Real.log_exp, Real.log_sqrt (by positivity), Real.log_div hn0.ne' h3p.ne',
      Real.log_sqrt (by norm_num)]
    ring
  have h' : |kashaev N - P * (1 + x)| ≤ P * (3 * 10 ^ 6 * M * Q) := by
    have e1 : P * (1 + x) = n * Real.exp (n * VOL_4_1 / (2 * π))
        * (Real.sqrt (π / (Real.sqrt 3 * (π / n))) * (1 + x)) := by rw [hP, mul_assoc]
    have e2 : 3 * 10 ^ 6 * M * Q = 3 * 10 ^ 6 * M / (n * Real.sqrt n) := by rw [hQ, mul_one_div]
    rw [e1, e2]; exact h
  clear h
  clear_value P
  have hrn : Real.sqrt n = s ^ 4 := by
    rw [← hs8, show s ^ 8 = (s ^ 4) ^ 2 by ring]; exact Real.sqrt_sq (by positivity)
  have hsL1 : 1 ≤ Real.sqrt L := by rw [Real.one_le_sqrt]; exact hL1
  have hsLL : Real.sqrt L ≤ L := by
    have := Real.sq_sqrt (show 0 ≤ L by linarith); nlinarith
  have hM1 : 1 ≤ M := by
    have : 1 ≤ L ^ 2 := one_le_pow₀ hL1
    rw [hM]; nlinarith
  have hM3 : M ≤ 512 * s ^ 3 := by
    rw [hM]
    calc L ^ 2 * Real.sqrt L ≤ L ^ 2 * L := mul_le_mul_of_nonneg_left hsLL (by positivity)
      _ = L ^ 3 := by ring
      _ ≤ (8 * s) ^ 3 := pow_le_pow_left₀ (by linarith) hL8 3
      _ = 512 * s ^ 3 := by ring
  have hs0 : 0 < s := by linarith
  have hQs : Q = 1 / s ^ 12 := by rw [hQ, hrn, ← hs8]; ring
  have hQ0 : 0 < Q := by rw [hQs]; positivity
  -- the error `E = 3·10⁶·M·Q` is small
  have hE1 : 3 * 10 ^ 6 * M * Q ≤ 1 / 100 := by
    have h1 : 3 * 10 ^ 6 * M * Q ≤ 3 * 10 ^ 6 * (512 * s ^ 3) * Q := by gcongr
    have h2 : 3 * 10 ^ 6 * (512 * s ^ 3) * Q = 1536000000 / s ^ 9 := by
      rw [hQs]; field_simp; ring
    have h3 : (56 : ℝ) ^ 9 ≤ s ^ 9 := pow_le_pow_left₀ (by norm_num) hs56 9
    have h4 : 1536000000 / s ^ 9 ≤ 1 / 100 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; norm_num at h3; linarith
    linarith
  have hE0 : 0 ≤ 3 * 10 ^ 6 * M * Q := by positivity
  have hx0 : 0 ≤ x := by positivity
  have hxn : x ≤ 1 / n := by
    have h1 : 11 * Real.sqrt 3 / 108 * π ≤ 1 := by
      have := Real.pi_lt_d2
      nlinarith [mul_le_mul h3u this.le hp0.le (by norm_num : (0:ℝ) ≤ 7/4)]
    rw [hx, show 11 * Real.sqrt 3 / 108 * (π / n) = (11 * Real.sqrt 3 / 108 * π) / n by ring]
    exact div_le_div_of_nonneg_right h1 hn0.le
  have hnQ : (1 / n) ^ 2 ≤ Q := by
    rw [hQs, ← hs8, show (1 / s ^ 8) ^ 2 = 1 / s ^ 16 by ring]
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (by linarith) (by norm_num))
  have hn100 : 1 / n ≤ 1 / 100 := one_div_le_one_div_of_le (by norm_num) (by linarith)
  -- `⟨4₁⟩_N = P·(1 + x + e)`
  set K := kashaev N with hK
  set e := K / P - (1 + x) with he
  have hKe : K = P * (1 + (x + e)) := by rw [he]; field_simp; ring
  have heE : |e| ≤ 3 * 10 ^ 6 * M * Q := by
    have h1 : P * |e| ≤ P * (3 * 10 ^ 6 * M * Q) := by
      calc P * |e| = |P * e| := by rw [abs_mul, abs_of_pos hP0]
        _ = |K - P * (1 + x)| := by congr 1; rw [hKe]; ring
        _ ≤ _ := h'
    exact le_of_mul_le_mul_left h1 hP0
  obtain ⟨he1, he2⟩ := abs_le.mp heE
  clear_value e
  set u := x + e with hu
  have hu1 : -(1 / 2) ≤ u := by linarith
  have h1u : 0 < 1 + u := by linarith
  -- `|log(1+u) − u| ≤ 2u²`
  have hlogu : |Real.log (1 + u) - u| ≤ 2 * u ^ 2 := by
    have hup : Real.log (1 + u) ≤ u := by
      have := Real.log_le_sub_one_of_pos h1u; linarith
    have hlo : 1 - (1 + u)⁻¹ ≤ Real.log (1 + u) := Real.one_sub_inv_le_log_of_pos h1u
    have hinv : (1 + u)⁻¹ ≤ 1 - u + 2 * u ^ 2 := by
      rw [inv_le_iff_one_le_mul₀ h1u]
      nlinarith [mul_nonneg (sq_nonneg u) (by linarith : 0 ≤ 1 + 2 * u)]
    have := sq_nonneg u
    rw [abs_le]; constructor <;> linarith
  have hu2 : 2 * u ^ 2 ≤ 10 ^ 6 * M * Q := by
    have a1 : u ^ 2 ≤ 2 * x ^ 2 + 2 * e ^ 2 := by
      have h1 := sq_nonneg (x - e)
      have h2 : 2 * x ^ 2 + 2 * e ^ 2 - (x + e) ^ 2 = (x - e) ^ 2 := by ring
      rw [hu]; linarith
    have a2 : x ^ 2 ≤ Q := (pow_le_pow_left₀ hx0 hxn 2).trans hnQ
    have a3 : e ^ 2 ≤ (3 * 10 ^ 6 * M * Q) * (1 / 100) := by
      rw [← sq_abs, sq]
      exact mul_le_mul heE (heE.trans hE1) (abs_nonneg _) hE0
    have a4 : Q ≤ M * Q := le_mul_of_one_le_left hQ0.le hM1
    have a5 : 10 ^ 6 * M * Q = 10 ^ 6 * (M * Q) := by ring
    have a6 : (3 * 10 ^ 6 * M * Q) * (1 / 100) = 30000 * (M * Q) := by ring
    have a7 : 0 ≤ M * Q := by positivity
    rw [a5]; rw [a6] at a3
    linarith
  have hlogK : Real.log K = Real.log P + Real.log (1 + u) := by
    rw [hKe]; exact Real.log_mul hP0.ne' h1u.ne'
  have hid : 2 * π / n * Real.log K - VOL_4_1
        - (3 * π * L / n - π * Real.log 3 / (2 * n) + 11 * Real.sqrt 3 * π ^ 2 / (54 * n ^ 2))
      = 2 * π / n * (Real.log (1 + u) - x) := by
    rw [hlogK, hlogP, hx]; field_simp; ring
  rw [hid, abs_mul, abs_of_pos (by positivity : 0 < 2 * π / n)]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  have hfin : |Real.log (1 + u) - x| ≤ 2 * u ^ 2 + |e| := by
    rw [show Real.log (1 + u) - x = (Real.log (1 + u) - u) + e by rw [hu]; ring]
    exact (abs_add_le _ _).trans (add_le_add hlogu le_rfl)
  calc |Real.log (1 + u) - x| ≤ 10 ^ 6 * M * Q + 3 * 10 ^ 6 * M * Q := hfin.trans (add_le_add hu2 heE)
    _ = 4 * 10 ^ 6 * M / (n * Real.sqrt n) := by rw [hQ]; ring

end QOU.Knot.FigureEightVolume
