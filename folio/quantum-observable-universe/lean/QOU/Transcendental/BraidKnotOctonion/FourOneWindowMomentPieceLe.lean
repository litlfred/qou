/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.FourOneModelWindow
import QOU.Transcendental.MathlibExt.GaussPoly.GaussMomentErrBLe

/-!
# The moment piece of the 4₁ window model error

For `0 < ε ≤ 1`, `a = √3ε`, `n ≥ 400`, window ends `L ≤ −α, β ≤ U` with `1 ≤ L`, `U ≤ n`,
`1/a ≤ n` and `e^{−aL²} ≤ n^{−10}`:

  `∑_{i<7} |c_i| · gaussMomentErr a α β i ≤ 1/n`

(`|c_i| ≤ 2`, `gaussMomentErr ≤ gaussMomentErrB ≤ 2(i+1)! n^{i+1} e^{−aL²}`, `7·2·2·7!·n^{7−10} ≤ 1/n`).

Archimedean step: T2 fourOneWindowMomentPiece_le
-/

namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt

theorem fourOneWindowMomentPiece_le {ε α β L U n : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) (hn : 400 ≤ n)
    (hL1 : 1 ≤ L) (hαL : L ≤ -α) (hαU : -α ≤ U) (hβL : L ≤ β) (hβU : β ≤ U) (hUn : U ≤ n)
    (hM : 1 / (Real.sqrt 3 * ε) ≤ n) (hex : Real.exp (-(Real.sqrt 3 * ε) * L ^ 2) ≤ (n ^ 10)⁻¹) :
    ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i| * gaussMomentErr (Real.sqrt 3 * ε) α β i
      ≤ 1 / n := by
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 2 := by nlinarith
  have ha : 0 < Real.sqrt 3 * ε := mul_pos h3p hε
  have hn0 : 0 < n := by linarith
  have hU0 : 0 ≤ U := by linarith
  have hE := Real.exp_pos (-(Real.sqrt 3 * ε) * L ^ 2)
  have hterm : ∀ i ∈ Finset.range 7, |fourOneModelCoeff ε i| * gaussMomentErr (Real.sqrt 3 * ε) α β i
      ≤ 2 * (2 * 5040 * n ^ 7 * (n ^ 10)⁻¹) := by
    intro i hi
    have hi7 : i < 7 := Finset.mem_range.mp hi
    have hc : |fourOneModelCoeff ε i| ≤ 2 := by
      have e2 : ε ^ 2 ≤ 1 := pow_le_one₀ hε.le hε1
      have e3 : ε ^ 3 ≤ 1 := pow_le_one₀ hε.le hε1
      have e4 : ε ^ 4 ≤ 1 := pow_le_one₀ hε.le hε1
      interval_cases i <;> simp only [fourOneModelCoeff]
      · rw [abs_le]; constructor <;> nlinarith
      · rw [abs_neg, abs_of_pos ha]; nlinarith
      · rw [abs_neg, abs_of_pos (by positivity)]; nlinarith
      · rw [abs_neg, abs_of_pos (by positivity)]; nlinarith
      · rw [abs_of_pos (by positivity)]; nlinarith
      · simp
      · rw [abs_of_pos (by positivity)]; nlinarith
    have hEr := gaussMomentErr_le_B ha (by linarith) hαL hαU hβL hβU i
    have hB := gaussMomentErrB_le ha hL1 (by linarith) hU0 hUn hM i
    have hf : ((i + 1).factorial : ℝ) ≤ 5040 := by
      have : (i + 1).factorial ≤ Nat.factorial 7 := Nat.factorial_le (by omega)
      exact_mod_cast this.trans (by decide)
    have hp : n ^ (i + 1) ≤ n ^ 7 := pow_le_pow_right₀ (by linarith) (by omega)
    have hErr0 : 0 ≤ gaussMomentErr (Real.sqrt 3 * ε) α β i := by
      have := abs_window_moment_sub_le (α := α) (β := β) ha (by linarith) (by linarith) i
      exact (abs_nonneg _).trans this
    have hchain : gaussMomentErr (Real.sqrt 3 * ε) α β i
        ≤ 2 * 5040 * n ^ 7 * (n ^ 10)⁻¹ := by
      refine hEr.trans (hB.trans ?_)
      have hf2 : 2 * ((i + 1).factorial : ℝ) ≤ 2 * 5040 := by linarith
      exact mul_le_mul (mul_le_mul hf2 hp (by positivity) (by positivity)) hex hE.le
        (by positivity)
    exact mul_le_mul hc hchain hErr0 (by norm_num)
  refine (Finset.sum_le_sum hterm).trans ?_
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hn7 : n ^ 7 * (n ^ 10)⁻¹ = (n ^ 3)⁻¹ := by field_simp
  have hn2 : (141120 : ℝ) ≤ n ^ 2 := by nlinarith
  calc (7 : ℝ) * (2 * (2 * 5040 * n ^ 7 * (n ^ 10)⁻¹)) = 141120 * (n ^ 3)⁻¹ := by
        rw [← hn7]; ring
    _ ≤ n ^ 2 * (n ^ 3)⁻¹ := mul_le_mul_of_nonneg_right hn2 (by positivity)
    _ = 1 / n := by field_simp

end QOU.Knot.FigureEightVolume
