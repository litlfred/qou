import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.SumWhiteheadGaussianProfileLe

/-!
# `WhiteheadOuterGaussianWindow`, step 14 of 17: `sum_abs_mul_whiteheadGaussianProfile_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 sum_abs_mul_whiteheadGaussianProfile_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

theorem sum_abs_mul_whiteheadGaussianProfile_le {N : ℕ} (hN : 1 ≤ N) :
    ∑ n ∈ Finset.range N, |(n : ℝ) - N / 2| * whiteheadGaussianProfile N n ≤ 8 * N := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hb : 0 < π / (2 * N) := by positivity
  have hb2 : 0 < π / (2 * N) / 2 := by positivity
  have hq : Real.exp (-(π ^ 2 / (π / (2 * N) / 2))) ≤ 1 / 3 := by
    apply exp_neg_le_third
    rw [show π ^ 2 / (π / (2 * N) / 2) = 4 * π * N by field_simp; ring]
    nlinarith [Real.pi_gt_three]
  have hK : (0 : ℝ) < 2 * Real.sqrt N := by positivity
  have hKb : 2 ≤ (2 * Real.sqrt N) ^ 2 * (π / (2 * N)) := by
    rw [mul_pow, Real.sq_sqrt hNpos.le]
    rw [show (2 : ℝ) ^ 2 * N * (π / (2 * N)) = 2 * π by field_simp]
    nlinarith [Real.pi_gt_three]
  have hterm : ∀ n ∈ Finset.range N, |(n : ℝ) - N / 2| * whiteheadGaussianProfile N n
      ≤ 2 * Real.sqrt N * Real.exp (-(π / (2 * N) / 2) * ((n : ℝ) - N / 2) ^ 2) := by
    intro n _
    rw [whiteheadGaussianProfile_eq]
    exact abs_mul_exp_neg_sq_le hb hK hKb
  refine le_trans (Finset.sum_le_sum hterm) ?_
  rw [← Finset.mul_sum]
  have h := range_sum_gaussian_le_two (c := (N : ℝ) / 2) hb2 hq N
  rw [show π / (π / (2 * N) / 2) = 4 * (N : ℝ) by field_simp; ring] at h
  have h4 : Real.sqrt (4 * (N : ℝ)) = 2 * Real.sqrt N := by
    rw [Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)]
  rw [h4] at h
  have hs := Real.sq_sqrt hNpos.le
  have hs0 := Real.sqrt_nonneg (N : ℝ)
  calc 2 * Real.sqrt N * ∑ n ∈ Finset.range N,
        Real.exp (-(π / (2 * N) / 2) * ((n : ℝ) - N / 2) ^ 2)
      ≤ 2 * Real.sqrt N * (2 * (2 * Real.sqrt N)) := by gcongr
    _ = 8 * N := by nlinarith

end QOU.Knot.FigureEightVolume
