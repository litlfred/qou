import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.VolBorromeanMemLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `BorromeanLevelCut`, step 7 of 7: `abs_two_pi_log_borromean_sub_vol_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BorromeanLevelCut.lean`, which holds step 1.

Archimedean step: T2 abs_two_pi_log_borromean_sub_vol_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Per-level error, absolute form.**
    `|(2π/N)·log ⟨𝓑₃⟩_N − 8G| ≤ (2π/N)·log N + 2·S(N) + 24·E(N) + (12π/N)·log 2`. -/
theorem abs_two_pi_log_borromean_sub_vol_le {N : ℕ} (hN6 : 6 ≤ N) :
    |(2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) - 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)|
      ≤ (2 * π / N) * Real.log N + 2 * borromeanSlack N + 24 * masterErr N
          + 12 * π / N * Real.log 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hlogN : 0 ≤ Real.log (N : ℝ) :=
    Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ N))
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h1 : 0 ≤ (2 * π / N) * Real.log N := by positivity
  have h2 : 0 ≤ 12 * π / N * Real.log 2 := by positivity
  obtain ⟨hl, hu⟩ := volBorromean_mem_level_cut hN6
  rw [abs_le]
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
