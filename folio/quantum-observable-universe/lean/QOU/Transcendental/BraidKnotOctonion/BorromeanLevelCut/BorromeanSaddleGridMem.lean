import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.BorromeanFunctionalGeNearSaddle
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `BorromeanLevelCut`, step 3 of 7: `borromean_saddle_grid_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BorromeanLevelCut.lean`, which holds step 1.

Archimedean step: T2 borromean_saddle_grid_mem
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The saddle grid point `a_N = ⌊3N/4⌋·(π/N)` sits in `[3π/4 − 3π/(4N), 3π/4]`. -/
theorem borromean_saddle_grid_mem {N : ℕ} (hN1 : 1 ≤ N) :
    3 * π / 4 - 3 * π / (4 * N) ≤ (↑(3 * N / 4) : ℝ) * (π / N)
      ∧ (↑(3 * N / 4) : ℝ) * (π / N) ≤ 3 * π / 4 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  constructor
  · have h6 : 3 * N ≤ 4 * (3 * N / 4) + 3 := by omega
    have h6' : (3:ℝ) * N ≤ 4 * (↑(3 * N / 4) : ℝ) + 3 := by exact_mod_cast h6
    have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
    have h3π : (3:ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
    rw [h3π] at hmul
    have hdiv : (3:ℝ) * π / (4 * N) = 3 / 4 * (π / N) := by field_simp
    rw [hdiv]
    linarith [hmul]
  · have h6 : 4 * (3 * N / 4) ≤ 3 * N := by omega
    have h6' : (4:ℝ) * (↑(3 * N / 4) : ℝ) ≤ 3 * N := by exact_mod_cast h6
    nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hfield]

end QOU.Knot.FigureEightVolume
