import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevLevelCut`, step 2 of 6: `saddle_grid_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevLevelCut.lean`, which holds step 1.

Archimedean step: T2 saddle_grid_mem
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The saddle grid point `x_N = 2⌊5N/6⌋·(π/N)` sits in `[5π/3 − 5π/(3N), 5π/3]`. -/
theorem saddle_grid_mem {N : ℕ} (hN1 : 1 ≤ N) :
    5 * π / 3 - 5 * π / (3 * N) ≤ 2 * ((↑(5 * N / 6) : ℝ) * (π / N))
      ∧ 2 * ((↑(5 * N / 6) : ℝ) * (π / N)) ≤ 5 * π / 3 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  constructor
  · have h6 : 5 * N ≤ 6 * (5 * N / 6) + 5 := by omega
    have h6' : (5:ℝ) * N ≤ 6 * (↑(5 * N / 6) : ℝ) + 5 := by exact_mod_cast h6
    have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
    have h5π : (5:ℝ) * ↑N * (π / ↑N) = 5 * π := by field_simp
    rw [h5π] at hmul
    have hdiv : (5:ℝ) * π / (3 * N) = 5 / 3 * (π / N) := by field_simp
    rw [hdiv]
    linarith [hmul]
  · have h6 : 6 * (5 * N / 6) ≤ 5 * N := by omega
    have h6' : (6:ℝ) * (↑(5 * N / 6) : ℝ) ≤ 5 * N := by exact_mod_cast h6
    nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hfield]

end QOU.Knot.FigureEightVolume
