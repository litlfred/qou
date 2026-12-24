import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyGaussYLe

/-!
# `KashaevConstant`, step 29 of 37: `eventually_tails_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_tails_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem eventually_tails_le :
    ∀ᶠ N : ℕ in atTop,
      (N : ℝ) * Real.exp (-(π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N))) ≤ winPhi N
      ∧ (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N))
          ≤ winPhi N := by
  filter_upwards [eventually_winW_sq_ge, eventually_gt_atTop 0] with N hsq hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have hpi := Real.pi_gt_three
  have hs3 : 1 < Real.sqrt 3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hs3' : Real.sqrt 3 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hWW : (0 : ℝ) ≤ (winW N : ℝ) * (winW N + 1) := by positivity
  set q := (winW N : ℝ) * (winW N + 1) / N with hq
  have hq0 : 0 ≤ q := by positivity
  unfold winPhi
  constructor
  · apply mul_le_mul_of_nonneg_left _ hNR.le
    apply Real.exp_le_exp.mpr
    have : π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N) = (π / Real.sqrt 3) * q := by
      rw [hq]; field_simp
    rw [this]
    have : 1 ≤ π / Real.sqrt 3 := by rw [le_div_iff₀ (by positivity)]; linarith
    nlinarith
  · apply mul_le_mul_of_nonneg_left _ hNR.le
    apply Real.exp_le_exp.mpr
    have : Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N = (Real.sqrt 3 * π) * q := by
      rw [hq]; field_simp
    rw [this]
    have h1' : 1 ≤ Real.sqrt 3 * π := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right h1' hq0]

end QOU.Knot.FigureEightVolume
