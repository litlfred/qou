import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut.LevelLeTwoPiLogKashaev
import QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevLevelCut`, step 5 of 6: `vol41_mem_level_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevLevelCut.lean`, which holds step 1.

Archimedean step: T2 vol41_mem_level_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`Vol(4₁)` as the level-`N` cut `{L_N | R_N}`.**  Both options are explicit
    in `N`, `⟨4₁⟩_N`, `E(N)`, `log 2`, `π`. -/
theorem vol41_mem_level_cut {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (kashaev N) - (2 * π / N) * Real.log N
        - 4 * masterErr N ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / (N : ℝ)) * Real.log (kashaev N) + 4 * masterErr N
        + 10 * π / (3 * N) * Real.log 2 := by
  have h : VOL_4_1 = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := rfl
  rw [h]
  have hu := two_pi_log_kashaev_le_level hN6
  have hl := level_le_two_pi_log_kashaev hN6
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
