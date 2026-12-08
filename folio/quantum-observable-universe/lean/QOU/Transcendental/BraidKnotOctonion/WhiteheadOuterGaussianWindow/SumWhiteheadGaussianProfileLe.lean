import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow.AbsWhiteheadInnerSumSubLe

/-!
# `WhiteheadOuterGaussianWindow`, step 13 of 17: `sum_whiteheadGaussianProfile_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadOuterGaussianWindow.lean`.

Archimedean step: T3 sum_whiteheadGaussianProfile_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.MathlibExt _root_.MathlibExt

theorem sum_whiteheadGaussianProfile_le {N : ℕ} (hN : 1 ≤ N) :
    ∑ n ∈ Finset.range N, whiteheadGaussianProfile N n ≤ 2 * Real.sqrt (2 * N) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hb : 0 < π / (2 * N) := by positivity
  have hq : Real.exp (-(π ^ 2 / (π / (2 * N)))) ≤ 1 / 3 := by
    apply exp_neg_le_third
    rw [show π ^ 2 / (π / (2 * N)) = 2 * π * N by field_simp]
    nlinarith [Real.pi_gt_three]
  have h := range_sum_gaussian_le_two (c := (N : ℝ) / 2) hb hq N
  rw [show π / (π / (2 * N)) = 2 * (N : ℝ) by field_simp] at h
  simpa [whiteheadGaussianProfile_eq] using h

end QOU.Knot.FigureEightVolume
