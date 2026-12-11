/-
  Vol(Whitehead octahedron) AS A CUT, ONE LEVEL AT A TIME — the explicit
  per-level error band of the four-tetrahedron (Whitehead-chain) positive sum.

  `WhiteheadChainVolume.tendsto_two_pi_log_whiteheadKashaev` proves, along the
  odd orders `N = 2M + 1`,

      (2π/N) · log P_M  →  4·Cl₂(π/2) = 4G = Vol(regular ideal octahedron),

  with both envelopes inside the proof of a limit.  This file states them at a
  single level `M ≥ 4` (`N = 2M + 1 ≥ 9`), every constant written down:

      L_N  ≤  4G  ≤  R_N,

      L_N = (2π/N)·log P_M − (2π/N)·log N − W(N) − 10·E(N),
      R_N = (2π/N)·log P_M + W(N) + 10·E(N) + (3π/N)·log 2,

  with `E(N) = masterErr N` (five windows `2 + 2 + 1` of the multi-window
  squeeze, doubled) and `W(N) = whiteheadSlack N` (one half-grid log-sine cell
  and the endpoint `clausen` value near `π`), both explicit and `O(log N / N)`.

  WHERE THE TETRAHEDRA ARE.  `4G` is one regular ideal octahedron, i.e. four
  ideal tetrahedra of shape `i = ζ₄`; the saddle `k* = ⌊N/4⌋` (`y = π/4`)
  carries `4G`, one `G = Im Li₂(i)` per tetrahedron.  The exact per-tetrahedron
  ħ-jets at this shape are in `QOU.Core.OctahedralShapeDilogJet`.

  CARRIER.  `P_M` is van der Veen's phase-free positive sum (Lemma 1) for the
  Whitehead chains `W_{a,b,c,d}` with `b ≥ 2`; the Whitehead link proper
  (`b = 1`) has an outer phase sum and is not covered here (see the header of
  `WhiteheadChainVolume`).

  THE NEW STEP is the right side.  The lower envelope is the single grid term
  at `k*`; its continuum value is `WF(y) = 2·clausen(2y) − 2·clausen(2y + π)` at
  the moving grid point `y_N = ⌊N/4⌋·π/N`, not `4G` itself.  The mean value
  theorem with `WF′(y) = 4·log(2 cos y) − 4·log(2 sin y) ≤ 4·log 2` on
  `[π/6, π/4]` pays for the offset `π/4 − y_N ≤ 3π/(4N)` with `(3π/N)·log 2`.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [vanderveen2008] R. van der Veen, Proof of the volume conjecture for Whitehead chains, arXiv:math/0611181.
-/
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.TwoPiLogWhiteheadLeLevel
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.WhiteheadFunctionalGeNearSaddle
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.WhiteheadTermFloorSaddle
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.LevelLeTwoPiLogWhitehead

/-!
# WhiteheadLevelCut

Archimedean step: T2 volOctahedron_mem_whitehead_level_cut

The earlier statements of this file are a chain of modules under
`WhiteheadLevelCut/`, one archimedean statement each (`qou-lean-rules` §7e).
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
