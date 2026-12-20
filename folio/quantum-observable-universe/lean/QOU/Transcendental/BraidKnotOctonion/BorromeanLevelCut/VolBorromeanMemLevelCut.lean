import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.LevelLeTwoPiLogBorromean
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `BorromeanLevelCut`, step 6 of 7: `volBorromean_mem_level_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BorromeanLevelCut.lean`, which holds step 1.

Archimedean step: T2 volBorromean_mem_level_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`Vol(𝓑₃) = 8G` as the level-`N` cut `{L_N | R_N}`.**  Both options are
    explicit in `N`, `⟨𝓑₃⟩_N`, `E(N)`, `S(N)`, `log 2`, `π`. -/
theorem volBorromean_mem_level_cut {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) - (2 * π / N) * Real.log N
        - 2 * borromeanSlack N - 24 * masterErr N ≤ 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
      ∧ 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        ≤ (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) + 2 * borromeanSlack N
          + 24 * masterErr N + 12 * π / N * Real.log 2 := by
  have hu := two_pi_log_borromean_le_level hN6
  have hl := level_le_two_pi_log_borromean hN6
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
