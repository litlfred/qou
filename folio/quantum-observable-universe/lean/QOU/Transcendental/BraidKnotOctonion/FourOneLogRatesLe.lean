/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevOneOverNCut

/-!
# Rates on a window `(W+1)² ≤ 4NL` for the 4₁ bound

For `N = s⁸`, `56 ≤ s`, `1 ≤ L ≤ 8s` and `(W+1)² ≤ 4NL`: `fourOneRBound N W ≤ 1`,
`3300(W+1)⁵/N⁴ + 42/N² ≤ 1`, and
`60000(W+1)⁵/N⁴ + 10⁶/(N√N) ≤ 3·10⁶·L²√L/(N√N)`. (Here `L` is any real; it is `log N` in use.)

Archimedean step: T2 fourOneLog_rates_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

set_option maxHeartbeats 2000000 in
theorem fourOneLog_rates_le {N W : ℕ} {L s : ℝ} (hV : ((W : ℝ) + 1) ^ 2 ≤ 4 * (N : ℝ) * L)
    (hL1 : 1 ≤ L) (hL8 : L ≤ 8 * s) (hs8 : s ^ 8 = N) (hs56 : 56 ≤ s) :
    fourOneRBound N W ≤ 1
      ∧ 3300 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 + 42 / (N : ℝ) ^ 2 ≤ 1
      ∧ 60000 * ((W : ℝ) + 1) ^ 5 / (N : ℝ) ^ 4 + 10 ^ 6 / ((N : ℝ) * Real.sqrt N)
          ≤ 3 * 10 ^ 6 * (L ^ 2 * Real.sqrt L) / ((N : ℝ) * Real.sqrt N) := by
  unfold fourOneRBound
  set n : ℝ := (N : ℝ) with hn
  set V : ℝ := (W : ℝ) + 1 with hVdef
  have hV0 : 0 ≤ V := by rw [hVdef]; positivity
  have hs0 : 0 < s := by linarith
  have hn0 : 0 < n := by rw [← hs8]; positivity
  set a := Real.sqrt n with ha
  set b := Real.sqrt L with hb
  have ha2 : a ^ 2 = n := Real.sq_sqrt hn0.le
  have hb2 : b ^ 2 = L := Real.sq_sqrt (by linarith)
  have ha0 : 0 ≤ a := Real.sqrt_nonneg _
  have hb0 : 0 ≤ b := Real.sqrt_nonneg _
  have has : a = s ^ 4 := by
    rw [ha, ← hs8, show s ^ 8 = (s ^ 4) ^ 2 by ring, Real.sqrt_sq (by positivity)]
  have hb1 : 1 ≤ b := by nlinarith
  have hbL : b ≤ L := by nlinarith
  have hVab : V ≤ 2 * a * b :=
    (pow_le_pow_iff_left₀ hV0 (by positivity) (by norm_num : (2 : ℕ) ≠ 0)).mp (by
      rw [mul_pow, mul_pow, ha2, hb2]; linarith)
  have hs3 : 51200 ≤ s ^ 3 := by nlinarith [pow_le_pow_left₀ (by norm_num) hs56 3]
  have hb3 : b ^ 3 ≤ s ^ 3 / 10 :=
    (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by norm_num : (2 : ℕ) ≠ 0)).mp (by
      have : (b ^ 3) ^ 2 = L ^ 3 := by rw [← hb2]; ring
      rw [this]
      have : L ^ 3 ≤ (8 * s) ^ 3 := pow_le_pow_left₀ (by linarith) hL8 3
      nlinarith)
  have hV3 : V ^ 3 ≤ 8 * a ^ 3 * b ^ 3 := by
    have := pow_le_pow_left₀ hV0 hVab 3; nlinarith
  have hV5 : V ^ 5 ≤ 32 * a ^ 5 * b ^ 5 := by
    have := pow_le_pow_left₀ hV0 hVab 5; nlinarith
  have hb5 : b ^ 5 ≤ 8 * s * (s ^ 3 / 10) := by
    have : b ^ 5 = b ^ 2 * b ^ 3 := by ring
    rw [this, hb2]
    exact mul_le_mul hL8 hb3 (by positivity) (by positivity)
  have hp0 := Real.pi_pos
  have hp : π ≤ 63 / 20 := by have := Real.pi_lt_d2; norm_num at this ⊢; linarith
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 7 / 4 := by nlinarith
  have hVs : V ≤ 2 * s ^ 4 * b := by rw [← has]; exact hVab
  have hns : n = s ^ 8 := hs8.symm
  have hb8 : b ≤ 8 * s := hbL.trans hL8
  have hsk : ∀ k : ℕ, 56 * s ^ k ≤ s ^ k * s := fun k => by
    have := mul_le_mul_of_nonneg_right hs56 (pow_nonneg hs0.le k)
    linarith
  have hpi2 : π ^ 2 ≤ (63 / 20) ^ 2 := pow_le_pow_left₀ hp0.le hp 2
  have hpi3 : π ^ 3 ≤ (63 / 20) ^ 3 := pow_le_pow_left₀ hp0.le hp 3
  have h3π : Real.sqrt 3 * π ≤ 7 / 4 * (63 / 20) := mul_le_mul h3u hp hp0.le (by norm_num)
  have hV1 : V ≤ 16 * s ^ 5 := by
    have := mul_le_mul_of_nonneg_left hb8 (by positivity : (0 : ℝ) ≤ 2 * s ^ 4)
    linarith
  have hV3 : V ^ 3 ≤ 8 * s ^ 12 * (s ^ 3 / 10) := by
    have h1 := pow_le_pow_left₀ hV0 hVs 3
    have h2 := mul_le_mul_of_nonneg_left hb3 (by positivity : (0 : ℝ) ≤ 8 * s ^ 12)
    have : (2 * s ^ 4 * b) ^ 3 = 8 * s ^ 12 * b ^ 3 := by ring
    linarith
  have hV2 : V ^ 2 ≤ 4 * s ^ 8 * (8 * s) := by
    have h1 := pow_le_pow_left₀ hV0 hVs 2
    have : (2 * s ^ 4 * b) ^ 2 = 4 * s ^ 8 * L := by rw [← hb2]; ring
    have h2 := mul_le_mul_of_nonneg_left hL8 (by positivity : (0 : ℝ) ≤ 4 * s ^ 8)
    linarith
  have hV4 : V ^ 4 ≤ (4 * s ^ 8 * (8 * s)) ^ 2 := by
    have := pow_le_pow_left₀ (by positivity) hV2 2
    rw [← pow_mul] at this; exact this
  have hV5' : V ^ 5 ≤ 32 * s ^ 20 * (8 * s * (s ^ 3 / 10)) := by
    have h1 := pow_le_pow_left₀ hV0 hVs 5
    have h2 := mul_le_mul_of_nonneg_left hb5 (by positivity : (0 : ℝ) ≤ 32 * s ^ 20)
    have : (2 * s ^ 4 * b) ^ 5 = 32 * s ^ 20 * b ^ 5 := by ring
    linarith
  clear_value n V a b
  have hn10 : (10 : ℝ) ≤ n := by
    rw [hns]; have := le_self_pow₀ (by linarith : (1 : ℝ) ≤ s) (by norm_num : (8 : ℕ) ≠ 0)
    linarith
  refine ⟨?_, ?_, ?_⟩
  · -- five terms, each `≤ 1/5`
    have t1 : Real.sqrt 3 * (π / n) * V ≤ 1 / 5 := by
      rw [show Real.sqrt 3 * (π / n) * V = Real.sqrt 3 * π * V / n by ring, div_le_iff₀ hn0, hns]
      have e3 := mul_le_mul h3π hV1 hV0 (by norm_num)
      have := hsk 5; have := hsk 6; have := hsk 7
      have : 56 ^ 3 * s ^ 5 ≤ s ^ 8 := by linarith
      linarith
    have t2 : 4 / 3 * (π / n) ^ 2 * V ^ 3 ≤ 1 / 5 := by
      rw [show 4 / 3 * (π / n) ^ 2 * V ^ 3 = 4 / 3 * (π ^ 2 * V ^ 3) / n ^ 2 by ring,
        div_le_iff₀ (pow_pos hn0 _), hns]
      have e3 := mul_le_mul hpi2 hV3 (by positivity) (by norm_num)
      have := hsk 15; have := pow_nonneg hs0.le 15
      linarith
    have t3 : 2 * Real.sqrt 3 / 3 * (π / n) ^ 3 * V ^ 4 ≤ 1 / 5 := by
      rw [show 2 * Real.sqrt 3 / 3 * (π / n) ^ 3 * V ^ 4
          = 2 / 3 * Real.sqrt 3 * (π ^ 3 * V ^ 4) / n ^ 3 by ring, div_le_iff₀ (pow_pos hn0 _), hns]
      have e3 := mul_le_mul hpi3 hV4 (by positivity) (by norm_num)
      have e4 := mul_le_mul_of_nonneg_left h3u (by positivity : (0 : ℝ) ≤ π ^ 3 * V ^ 4)
      have : (4 * s ^ 8 * (8 * s)) ^ 2 = 1024 * s ^ 18 := by ring
      have h5 : 56 ^ 6 * s ^ 18 ≤ (s ^ 8) ^ 3 := by
        have := pow_nonneg hs0.le 18; have := hsk 18; have := hsk 19; have := hsk 20
        have := hsk 21; have := hsk 22; have := hsk 23; linarith
      have h18 := pow_nonneg hs0.le 18
      have h6 : 0 ≤ π ^ 3 * V ^ 4 := by positivity
      rw [this] at e3
      generalize π ^ 3 * V ^ 4 = P at e3 e4 h6 ⊢
      generalize Real.sqrt 3 = r at e4 ⊢
      linarith only [e3, e4, h5, h18, h6]
    have t4 : 2 * (π / n) ^ 2 * V ^ 2 ≤ 1 / 5 := by
      rw [show 2 * (π / n) ^ 2 * V ^ 2 = 2 * (π ^ 2 * V ^ 2) / n ^ 2 by ring,
        div_le_iff₀ (pow_pos hn0 _), hns]
      have e3 := mul_le_mul hpi2 hV2 (by positivity) (by norm_num)
      have h5 : 56 ^ 7 * s ^ 9 ≤ (s ^ 8) ^ 2 := by
        have := pow_nonneg hs0.le 9; have := hsk 9; have := hsk 10; have := hsk 11; have := hsk 12
        have := hsk 13; have := hsk 14; have := hsk 15; linarith
      have h9 := pow_nonneg hs0.le 9
      linarith only [e3, h5, h9]
    have t5 : Real.sqrt 3 / 6 * (π / n) ≤ 1 / 5 := by
      rw [show Real.sqrt 3 / 6 * (π / n) = Real.sqrt 3 * π / 6 / n by ring, div_le_iff₀ hn0]
      linarith
    linarith
  · have e1 : 3300 * V ^ 5 / n ^ 4 ≤ 1 / 2 := by
      rw [div_le_iff₀ (pow_pos hn0 _), hns]
      have h5 : 56 ^ 8 * s ^ 24 ≤ (s ^ 8) ^ 4 := by
        have := pow_nonneg hs0.le 24; have := hsk 24; have := hsk 25; have := hsk 26; have := hsk 27
        have := hsk 28; have := hsk 29; have := hsk 30; have := hsk 31; linarith
      have h24 := pow_nonneg hs0.le 24
      linarith only [hV5', h5, h24]
    have e2 : 42 / n ^ 2 ≤ 1 / 2 := by
      rw [div_le_iff₀ (pow_pos hn0 _)]
      have : 10 * n ≤ n ^ 2 := by rw [sq]; exact mul_le_mul_of_nonneg_right hn10 hn0.le
      linarith
    linarith
  · have hna' : n * a = a ^ 3 := by rw [← ha2]; ring
    rw [hna']
    have ha3 : 0 < a ^ 3 := by rw [has]; positivity
    have e1 : 60000 * V ^ 5 / n ^ 4 ≤ 1920000 * (L ^ 2 * b) / a ^ 3 := by
      rw [div_le_div_iff₀ (by positivity) ha3]
      have e4 : n ^ 4 = a ^ 3 * a ^ 5 := by rw [← ha2]; ring
      rw [e4]
      have : L ^ 2 * b = b ^ 5 := by rw [← hb2]; ring
      rw [this]
      have := mul_le_mul_of_nonneg_left hV5 (by positivity : (0 : ℝ) ≤ 60000 * a ^ 3)
      nlinarith
    have e2 : (10 : ℝ) ^ 6 / a ^ 3 ≤ 10 ^ 6 * (L ^ 2 * b) / a ^ 3 := by
      apply div_le_div_of_nonneg_right _ ha3.le
      have : 1 ≤ L ^ 2 * b := by nlinarith
      nlinarith
    have e3 : 1920000 * (L ^ 2 * b) / a ^ 3 + 10 ^ 6 * (L ^ 2 * b) / a ^ 3
        ≤ 3 * 10 ^ 6 * (L ^ 2 * b) / a ^ 3 := by
      rw [← add_div]; apply div_le_div_of_nonneg_right _ ha3.le
      have : 0 ≤ L ^ 2 * b := by positivity
      linarith
    linarith

end QOU.Knot.FigureEightVolume
