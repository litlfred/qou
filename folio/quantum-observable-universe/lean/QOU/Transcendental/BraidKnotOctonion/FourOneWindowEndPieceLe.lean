/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneM0Le
import QOU.Transcendental.BraidKnotOctonion.FourOneM1Le

/-!
# The endpoint piece of the 4₁ window model error

For `0 < ε ≤ 1`, `n ≥ 400` and endpoint factors `0 ≤ e₁, e₂ ≤ n^{−5}`:
`(fourOneM0 ε/2 + fourOneM1 ε/12)·(e₁ + e₂) ≤ 65/n` (`fourOneM0 ≤ 23`, `fourOneM1 ≤ 250`).

Archimedean step: T2 fourOneWindowEndPiece_le
-/

namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt

theorem fourOneWindowEndPiece_le {ε e₁ e₂ n : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) (hn : 400 ≤ n)
    (he₁ : 0 ≤ e₁) (he₂ : 0 ≤ e₂) (h₁ : e₁ ≤ (n ^ 5)⁻¹) (h₂ : e₂ ≤ (n ^ 5)⁻¹) :
    (fourOneM0 ε / 2 + fourOneM1 ε / 12) * (e₁ + e₂) ≤ 65 / n := by
  have hn0 : 0 < n := by linarith
  have m0 := fourOneM0_le hε hε1
  have m1 := fourOneM1_le hε hε1
  have hb : 0 < Real.sqrt 3 * ε / 2 := by positivity
  have hgpb : ∀ i, 0 ≤ gaussPowBound (Real.sqrt 3 * ε / 2) i := by
    intro i; unfold gaussPowBound; split_ifs <;> positivity
  have m0' : 0 ≤ fourOneM0 ε :=
    Finset.sum_nonneg fun i _ => mul_nonneg (abs_nonneg _) (hgpb i)
  have m1' : 0 ≤ fourOneM1 ε := by
    refine Finset.sum_nonneg fun i _ => mul_nonneg (abs_nonneg _) ?_
    have : 0 ≤ Real.sqrt 3 * ε := by positivity
    exact add_nonneg (mul_nonneg (Nat.cast_nonneg _) (hgpb _))
      (mul_nonneg (mul_nonneg zero_le_two this) (hgpb _))
  have hn5 : (n ^ 5)⁻¹ ≤ n⁻¹ / 10 ^ 6 := by
    have h4 : (10 : ℝ) ^ 6 ≤ n ^ 4 := by
      calc (10 : ℝ) ^ 6 ≤ 400 ^ 4 := by norm_num
        _ ≤ n ^ 4 := pow_le_pow_left₀ (by norm_num) hn 4
    rw [div_eq_mul_inv, ← mul_inv, inv_le_inv₀ (by positivity) (by positivity)]
    calc n * 10 ^ 6 ≤ n * n ^ 4 := mul_le_mul_of_nonneg_left h4 hn0.le
      _ = n ^ 5 := by ring
  have hsum : e₁ + e₂ ≤ 2 * (n⁻¹ / 10 ^ 6) := by linarith
  have hc : fourOneM0 ε / 2 + fourOneM1 ε / 12 ≤ 23 / 2 + 250 / 12 := by linarith
  have hc0 : 0 ≤ fourOneM0 ε / 2 + fourOneM1 ε / 12 := by positivity
  calc (fourOneM0 ε / 2 + fourOneM1 ε / 12) * (e₁ + e₂)
      ≤ (23 / 2 + 250 / 12) * (2 * (n⁻¹ / 10 ^ 6)) :=
        mul_le_mul hc hsum (by positivity) (by norm_num)
    _ ≤ 65 / n := by
        rw [div_eq_mul_inv 65 n]
        have : 0 < n⁻¹ := inv_pos.mpr hn0
        nlinarith

end QOU.Knot.FigureEightVolume
