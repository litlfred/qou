/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowModelSumScaled

/-!
# The scaled fourth-derivative constant is `O(ε²)`

For `0 < ε ≤ 1`, `fourOneD4Const ε ≤ 20000 ε²`. Term by term with `s² = √3ε ≤ 2ε`, `s ≤ 2`:
`i = 0` gives `≤ 368ε²`, `i = 1` `≤ 1952ε²`, `i = 2` `≤ 500ε²`, `i = 3` `≤ 3696ε²`,
`i = 4` `≤ 3712ε²`, `i = 6` `≤ 8785ε²` (using `√3 ≥ 17/10`). So the window Euler–Maclaurin error
of the 4₁ `1/N` cut is at most `(2W)·20000ε²/720`.

Archimedean step: T3 fourOneD4Const_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem fourOneD4Const_le {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    fourOneD4Const ε ≤ 20000 * ε ^ 2 := by
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 2 := by nlinarith
  have h3l : 17 / 10 ≤ Real.sqrt 3 := by nlinarith
  have ha : 0 < Real.sqrt 3 * ε := mul_pos h3p hε
  set s := Real.sqrt (Real.sqrt 3 * ε) with hsdef
  have hs : 0 < s := Real.sqrt_pos.mpr ha
  have hs2 : s ^ 2 = Real.sqrt 3 * ε := Real.sq_sqrt ha.le
  have hs2u : s ^ 2 ≤ 2 * ε := by rw [hs2]; nlinarith
  have hsu : s ≤ 2 := by nlinarith
  unfold fourOneD4Const
  rw [← hsdef]
  clear_value s
  have t0 : |1 - Real.sqrt 3 / 6 * ε| * (s ^ 4 * (s ^ 0)⁻¹ * 92) ≤ 368 * ε ^ 2 := by
    rw [abs_of_nonneg (by nlinarith)]
    have : s ^ 4 = (s ^ 2) ^ 2 := by ring
    rw [pow_zero, inv_one, mul_one, this]
    have hq : (s ^ 2) ^ 2 ≤ (2 * ε) ^ 2 := by gcongr
    have h1 : 1 - Real.sqrt 3 / 6 * ε ≤ 1 := by nlinarith
    nlinarith [sq_nonneg (s ^ 2), sq_nonneg ε]
  have t1 : |-(Real.sqrt 3 * ε)| * (s ^ 4 * (s ^ 1)⁻¹ * 244) ≤ 1952 * ε ^ 2 := by
    rw [abs_neg, abs_of_pos ha]
    have : s ^ 4 * (s ^ 1)⁻¹ = s * s ^ 2 := by field_simp
    rw [this]
    have hss : s * s ^ 2 ≤ 2 * (2 * ε) := by gcongr
    have : Real.sqrt 3 * ε ≤ 2 * ε := by nlinarith
    nlinarith [mul_pos hs (pow_pos hs 2)]
  have t2 : |-(ε ^ 2 / 2)| * (s ^ 4 * (s ^ 2)⁻¹ * 500) ≤ 500 * ε ^ 2 := by
    rw [abs_neg, abs_of_pos (by positivity)]
    have : s ^ 4 * (s ^ 2)⁻¹ = s ^ 2 := by field_simp
    rw [this]
    nlinarith [pow_pos hε 2, pow_pos hε 3]
  have t3 : |-(4 / 3 * ε ^ 2)| * (s ^ 4 * (s ^ 3)⁻¹ * 1386) ≤ 3696 * ε ^ 2 := by
    rw [abs_neg, abs_of_pos (by positivity)]
    have : s ^ 4 * (s ^ 3)⁻¹ = s := by field_simp
    rw [this]
    nlinarith [pow_pos hε 2]
  have t4 : |2 * Real.sqrt 3 / 3 * ε ^ 3| * (s ^ 4 * (s ^ 4)⁻¹ * 2784) ≤ 3712 * ε ^ 2 := by
    rw [abs_of_pos (by positivity)]
    have : s ^ 4 * (s ^ 4)⁻¹ = 1 := by field_simp
    rw [this]
    have : ε ^ 3 ≤ ε ^ 2 := by nlinarith [pow_pos hε 2]
    nlinarith [pow_pos hε 2, pow_pos hε 3]
  have t5 : |(0 : ℝ)| * (s ^ 4 * (s ^ 5)⁻¹ * 8400) = 0 := by simp
  have t6 : |8 / 9 * ε ^ 4| * (s ^ 4 * (s ^ 6)⁻¹ * 16800) ≤ 8785 * ε ^ 2 := by
    rw [abs_of_pos (by positivity)]
    have : s ^ 4 * (s ^ 6)⁻¹ = (Real.sqrt 3 * ε)⁻¹ := by rw [← hs2]; field_simp
    rw [this]
    rw [show 8 / 9 * ε ^ 4 * ((Real.sqrt 3 * ε)⁻¹ * 16800) = 8 / 9 * 16800 * ε ^ 3 / Real.sqrt 3 by
      field_simp]
    rw [div_le_iff₀ h3p]
    nlinarith [pow_pos hε 2, pow_pos hε 3]
  let bnd : ℕ → ℝ := fun i => match i with
    | 0 => 368 | 1 => 1952 | 2 => 500 | 3 => 3696 | 4 => 3712 | 6 => 8785 | _ => 0
  calc _ ≤ ∑ i ∈ Finset.range 7, bnd i * ε ^ 2 := Finset.sum_le_sum fun i hi => by
        have hi7 : i < 7 := Finset.mem_range.mp hi
        interval_cases i <;> simp only [fourOneModelCoeff, gaussD4H, bnd]
        · exact t0
        · exact t1
        · exact t2
        · exact t3
        · exact t4
        · rw [t5]; simp
        · exact t6
    _ = (∑ i ∈ Finset.range 7, bnd i) * ε ^ 2 := by rw [Finset.sum_mul]
    _ ≤ 20000 * ε ^ 2 := by
        gcongr
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, bnd]
        norm_num
end QOU.Knot.FigureEightVolume
