import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol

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

Archimedean step: T2 two_pi_log_whitehead_le_level

The other archimedean statements of this file are one per module in the `WhiteheadLevelCut/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.VolOctahedronMemWhiteheadLevelCut` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Right side of the level cut (upper envelope).**  For `N = 2M + 1`, `M ≥ 2`,
    `(2π/N)·log P_M ≤ 4G + (2π/N)·log N + W(N) + 10·E(N)`. -/
theorem two_pi_log_whitehead_le_level {M : ℕ} (hM2 : 2 ≤ M) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log ((2 * M + 1 : ℕ) : ℝ)
          + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack (2 * M + 1)
          + 10 * masterErr (2 * M + 1) := by
  set N := 2 * M + 1 with hNdef
  have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
  have hne : (Finset.range (M + 1)).Nonempty :=
    ⟨0, Finset.mem_range.mpr (by omega)⟩
  obtain ⟨k₀, hk₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (whiteheadTerm N M)
  have hk₀M : k₀ ≤ M := by
    have := Finset.mem_range.mp hk₀
    omega
  have hT0 : 0 < whiteheadTerm N M k₀ := whiteheadTerm_pos (by omega)
  have hsum : whiteheadKashaev N M ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
    unfold whiteheadKashaev
    calc ∑ i ∈ Finset.range (M + 1), whiteheadTerm N M i
        ≤ ∑ _i ∈ Finset.range (M + 1), whiteheadTerm N M k₀ := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [← hEq]
          exact Finset.le_sup' (whiteheadTerm N M) hi
      _ = ((M + 1 : ℕ) : ℝ) * whiteheadTerm N M k₀ := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
      _ ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
          have hcard : ((M + 1 : ℕ) : ℝ) ≤ ((N:ℕ):ℝ) := by
            exact_mod_cast (by omega : M + 1 ≤ N)
          nlinarith [hT0]
  have hlogle : Real.log (whiteheadKashaev N M)
      ≤ Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) := by
    calc Real.log (whiteheadKashaev N M)
        ≤ Real.log (((N:ℕ):ℝ) * whiteheadTerm N M k₀) :=
          Real.log_le_log (whiteheadKashaev_pos (by omega)) hsum
      _ = Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) :=
          Real.log_mul (ne_of_gt hNpos) hT0.ne'
  have hceil := whiteheadTerm_ceiling (N := N) (M := M) (k := k₀) rfl hM2 hk₀M
  have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
  calc (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadKashaev N M)
      ≤ (2 * π / ((N:ℕ):ℝ)) * (Real.log ((N:ℕ):ℝ)
          + Real.log (whiteheadTerm N M k₀)) := hmul
    _ = (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k₀) := by ring
    _ ≤ (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
        + 10 * masterErr N := by linarith [hceil]

end QOU.Knot.FigureEightVolume
