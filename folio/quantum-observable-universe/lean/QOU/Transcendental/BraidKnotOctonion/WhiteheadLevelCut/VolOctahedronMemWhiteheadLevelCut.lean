import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.LevelLeTwoPiLogWhitehead
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol

/-!
# `WhiteheadLevelCut`, step 5 of 5: `volOctahedron_mem_whitehead_level_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadLevelCut.lean`, which holds step 1.

Archimedean step: T2 volOctahedron_mem_whitehead_level_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`4G` as the level-`N` cut `{L_N | R_N}`** (`N = 2M + 1`, `M ≥ 4`).  Both
    options are explicit in `N`, `P_M`, `E(N)`, `W(N)`, `log 2`, `π`. -/
theorem volOctahedron_mem_whitehead_level_cut {M : ℕ} (hM4 : 4 ≤ M) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
        - (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log ((2 * M + 1 : ℕ) : ℝ)
        - whiteheadSlack (2 * M + 1) - 10 * masterErr (2 * M + 1)
        ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
      ∧ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
          + whiteheadSlack (2 * M + 1) + 10 * masterErr (2 * M + 1)
          + 3 * π / ((2 * M + 1 : ℕ) : ℝ) * Real.log 2 := by
  have hu := two_pi_log_whitehead_le_level (M := M) (by omega)
  have hl := level_le_two_pi_log_whitehead hM4
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
