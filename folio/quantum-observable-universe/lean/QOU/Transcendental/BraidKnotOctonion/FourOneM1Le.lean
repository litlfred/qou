/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneHalfBound1
import QOU.Transcendental.MathlibExt.GaussPoly.GaussPowBoundSq

/-!
# The endpoint constant `fourOneM1 ε ≤ 250` for `0 < ε ≤ 1`

As for `fourOneM0_le`, with `√3ε = 2r²`: the `i`-th term is
`|c_i| (i β_{i−1}/r^{i−1} + 4 r² β_{i+1}/r^{i+1}) ≤ κ_i (i β_{i−1} + 4β_{i+1}) (6/5)^{q_i}`, summing to
`≈ 248.4`.

Archimedean step: T3 fourOneM1_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem fourOneM1_le {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) : fourOneM1 ε ≤ 250 := by
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 2 := by nlinarith
  have h3l : 17 / 10 ≤ Real.sqrt 3 := by nlinarith
  have hb : 0 < Real.sqrt 3 * ε / 2 := by positivity
  set r := Real.sqrt (Real.sqrt 3 * ε / 2) with hrdef
  have hr : 0 < r := Real.sqrt_pos.mpr hb
  have hr2 : r ^ 2 = Real.sqrt 3 * ε / 2 := Real.sq_sqrt hb.le
  have hr1 : r ≤ 1 := by nlinarith
  have hεr : ε ≤ 6 / 5 * r ^ 2 := by rw [hr2]; nlinarith
  have H : ∀ q p : ℕ, p ≤ 2 * q → ε ^ q / r ^ p ≤ (6 / 5) ^ q := by
    intro q p hqp
    rw [div_le_iff₀ (pow_pos hr p)]
    calc ε ^ q ≤ (6 / 5 * r ^ 2) ^ q := pow_le_pow_left₀ hε.le hεr q
      _ = (6 / 5) ^ q * r ^ p * r ^ (2 * q - p) := by
          rw [mul_pow, ← pow_mul, mul_assoc, ← pow_add]; congr 2; omega
      _ ≤ (6 / 5) ^ q * r ^ p * 1 := by gcongr; exact pow_le_one₀ hr.le hr1
      _ = _ := by ring
  have H2 : ∀ q p : ℕ, p ≤ 2 * q + 2 → ε ^ q * r ^ 2 / r ^ p ≤ (6 / 5) ^ q := by
    intro q p hqp
    rw [div_le_iff₀ (pow_pos hr p)]
    calc ε ^ q * r ^ 2 ≤ (6 / 5 * r ^ 2) ^ q * r ^ 2 := by
          gcongr
      _ = (6 / 5) ^ q * r ^ p * r ^ (2 * q + 2 - p) := by
          rw [mul_pow, ← pow_mul, mul_assoc, mul_assoc, ← pow_add, ← pow_add]; congr 2; omega
      _ ≤ (6 / 5) ^ q * r ^ p * 1 := by gcongr; exact pow_le_one₀ hr.le hr1
      _ = _ := by ring
  have G : ∀ (c κ m β β' : ℝ) (q p p' : ℕ), |c| ≤ κ * ε ^ q → 0 ≤ m → 0 ≤ β → 0 ≤ β' →
      p ≤ 2 * q → p' ≤ 2 * q + 2 →
      |c| * (m * (β / r ^ p) + 2 * (Real.sqrt 3 * ε) * (β' / r ^ p'))
        ≤ κ * (m * β + 4 * β') * (6 / 5) ^ q := by
    intro c κ m β β' q p p' hc hm hβ hβ' hqp hqp'
    have hκε : 0 ≤ κ * ε ^ q := (abs_nonneg c).trans hc
    have hκ : 0 ≤ κ := by
      by_contra h; push_neg at h; nlinarith [pow_pos hε q]
    have ha : Real.sqrt 3 * ε = 2 * r ^ 2 := by rw [hr2]; ring
    rw [ha]
    calc |c| * (m * (β / r ^ p) + 2 * (2 * r ^ 2) * (β' / r ^ p'))
        ≤ κ * ε ^ q * (m * (β / r ^ p) + 2 * (2 * r ^ 2) * (β' / r ^ p')) := by gcongr
      _ = κ * (m * β * (ε ^ q / r ^ p) + 4 * β' * (ε ^ q * r ^ 2 / r ^ p')) := by ring
      _ ≤ κ * (m * β * (6 / 5) ^ q + 4 * β' * (6 / 5) ^ q) := by
          gcongr
          · exact H q p hqp
          · exact H2 q p' hqp'
      _ = _ := by ring
  unfold fourOneM1
  rw [← hr2]
  simp only [gaussPowBound_sq hr]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  have c0 : |fourOneModelCoeff ε 0| ≤ 1 * ε ^ 0 := by
    simp only [fourOneModelCoeff, pow_zero, mul_one]
    rw [abs_le]; constructor <;> nlinarith
  have c1 : |fourOneModelCoeff ε 1| ≤ 2 * ε ^ 1 := by
    simp only [fourOneModelCoeff, pow_one, abs_neg, abs_of_pos (mul_pos h3p hε)]; nlinarith
  have c2 : |fourOneModelCoeff ε 2| ≤ 1 / 2 * ε ^ 2 := by
    simp only [fourOneModelCoeff, abs_neg]; rw [abs_of_pos (by positivity)]; linarith
  have c3 : |fourOneModelCoeff ε 3| ≤ 4 / 3 * ε ^ 2 := by
    simp only [fourOneModelCoeff, abs_neg]; rw [abs_of_pos (by positivity)]
  have c4 : |fourOneModelCoeff ε 4| ≤ 4 / 3 * ε ^ 3 := by
    simp only [fourOneModelCoeff]; rw [abs_of_pos (by positivity)]
    nlinarith [pow_pos hε 3]
  have c5 : |fourOneModelCoeff ε 5| ≤ 0 * ε ^ 3 := by simp [fourOneModelCoeff]
  have c6 : |fourOneModelCoeff ε 6| ≤ 8 / 9 * ε ^ 4 := by
    simp only [fourOneModelCoeff]; rw [abs_of_pos (by positivity)]
  have g0 := G _ _ ((0 : ℕ) : ℝ) (gaussPowBeta (0 - 1)) (gaussPowBeta (0 + 1)) 0 (0 - 1) (0 + 1) c0
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g1 := G _ _ ((1 : ℕ) : ℝ) (gaussPowBeta (1 - 1)) (gaussPowBeta (1 + 1)) 1 (1 - 1) (1 + 1) c1
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g2 := G _ _ ((2 : ℕ) : ℝ) (gaussPowBeta (2 - 1)) (gaussPowBeta (2 + 1)) 2 (2 - 1) (2 + 1) c2
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g3 := G _ _ ((3 : ℕ) : ℝ) (gaussPowBeta (3 - 1)) (gaussPowBeta (3 + 1)) 2 (3 - 1) (3 + 1) c3
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g4 := G _ _ ((4 : ℕ) : ℝ) (gaussPowBeta (4 - 1)) (gaussPowBeta (4 + 1)) 3 (4 - 1) (4 + 1) c4
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g5 := G _ _ ((5 : ℕ) : ℝ) (gaussPowBeta (5 - 1)) (gaussPowBeta (5 + 1)) 3 (5 - 1) (5 + 1) c5
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  have g6 := G _ _ ((6 : ℕ) : ℝ) (gaussPowBeta (6 - 1)) (gaussPowBeta (6 + 1)) 4 (6 - 1) (6 + 1) c6
    (by norm_num) (by norm_num [gaussPowBeta, Nat.factorial])
    (by norm_num [gaussPowBeta, Nat.factorial]) (by norm_num) (by norm_num)
  norm_num [gaussPowBeta, Nat.factorial] at g0 g1 g2 g3 g4 g5 g6 ⊢
  linarith

end QOU.Knot.FigureEightVolume
