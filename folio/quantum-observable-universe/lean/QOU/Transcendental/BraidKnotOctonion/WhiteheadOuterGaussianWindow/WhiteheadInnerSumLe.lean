import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.ExpNegLeThird

/-!
# `WhiteheadOuterGaussianWindow`, step 11 of 17: `whiteheadInnerSum_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 whiteheadInnerSum_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

/-- Upper bound on the inner `k`-sum: `T_n ≤ 2√(N/2)`. -/
theorem whiteheadInnerSum_le {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    ∑ k ∈ Finset.range (N - n), whiteheadInnerGauss N n k ≤ 2 * Real.sqrt ((N : ℝ) / 2) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have ha : 0 < 2 * π / N := by positivity
  have hpa : π / (2 * π / N) = (N : ℝ) / 2 := by field_simp
  have hq : Real.exp (-(π ^ 2 / (2 * π / N))) ≤ 1 / 3 := by
    apply exp_neg_le_third
    rw [show π ^ 2 / (2 * π / N) = π * N / 2 by field_simp]
    nlinarith [Real.pi_gt_three]
  have h := range_sum_gaussian_le_two (c := ((N - n : ℕ) : ℝ) / 2) ha hq (N - n)
  rw [hpa] at h
  simpa [whiteheadInnerGauss] using h

end QOU.Knot.FigureEightVolume
