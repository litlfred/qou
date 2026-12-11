import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.TwoPiLogWhiteheadLeLevel
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.WhiteheadFunctionalGeNearSaddle
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.WhiteheadTermFloorSaddle

/-!
# `level_le_two_pi_log_whitehead`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut`:
WhiteheadLevelCut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 level_le_two_pi_log_whitehead
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **Left side of the level cut (lower envelope, against `4G` itself).**
    For `N = 2M + 1`, `M ≥ 4`:
    `4G − W(N) − 10·E(N) − (3π/N)·log 2 ≤ (2π/N)·log P_M`. -/
theorem level_le_two_pi_log_whitehead {M : ℕ} (hM4 : 4 ≤ M) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - whiteheadSlack (2 * M + 1)
        - 10 * masterErr (2 * M + 1) - 3 * π / ((2 * M + 1 : ℕ) : ℝ) * Real.log 2
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M) := by
  have hfl := whiteheadTerm_floor_saddle hM4
  set N := 2 * M + 1 with hNdef
  set k := N / 4 with hkdef
  have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
  have hT := whiteheadTerm_le_whiteheadKashaev (N := N) (M := M) (k := k)
    (by omega) (Finset.mem_range.mpr (by omega))
  have hTpos : 0 < whiteheadTerm N M k := whiteheadTerm_pos (by omega)
  have hlog := Real.log_le_log hTpos hT
  have hmul := mul_le_mul_of_nonneg_left hlog h2πN
  linarith [hfl, hmul]

end QOU.Knot.FigureEightVolume
