import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-
  Vol(Borromean) AS A CUT, ONE LEVEL AT A TIME — the explicit per-level error
  band of the eight-tetrahedron (Borromean) state sum.

  `BorromeanVolume.tendsto_two_pi_log_borromeanKashaev` proves

      (2π/N) · log ⟨𝓑₃⟩_N  →  Vol(𝓑₃) = 8·Cl₂(π/2) = 8G,

  with both envelopes inside the proof of a limit.  This file states them at
  a single level `N ≥ 6`, with every constant written down, so each level of
  the tower gives a left and a right option for `Vol(𝓑₃)`:

      L_N  ≤  8G  ≤  R_N,

      L_N = (2π/N)·log ⟨𝓑₃⟩_N − (2π/N)·log N − 2·S(N) − 24·E(N),
      R_N = (2π/N)·log ⟨𝓑₃⟩_N + 2·S(N) + 24·E(N) + (12π/N)·log 2,

  with `E(N) = masterErr N` (the k-uniform Riemann-sum error of the
  multi-window squeeze, 12 windows `8 + 2 + 2`) and `S(N) = borromeanSlack N`
  (endpoint `clausen` values and one log-sine cell).  Both are explicit and
  of size `O(log N / N)`.  Same shape as `KashaevLevelCut` for `4₁`.

  WHERE THE TETRAHEDRA ARE.  The Borromean complement is two regular ideal
  octahedra, i.e. eight ideal tetrahedra of shape `i = ζ₄`; the saddle
  `l* = ⌊3N/4⌋` carries `8G`, one `G = Im Li₂(i)` per tetrahedron.  The exact
  per-tetrahedron ħ-jets at this shape are in `QOU.Core.OctahedralShapeDilogJet`.

  THE NEW STEP is the right side.  The lower envelope is the single grid term
  at `l*`; its continuum value is the Borromean functional
  `G(a) = −4·clausen(2a) + clausen(4a − 2π)` at the moving grid point
  `a_N = ⌊3N/4⌋·π/N`, not `8G` itself.  The mean value theorem with
  `G′(a) = 8·log(2 sin a) − 4·log(2 sin(2a − π)) ≤ 8·log 2` on
  `[7π/12, 3π/4]` pays for the offset `3π/4 − a_N ≤ 3π/(4N)` with
  `(6π/N)·log 2` per term, `(12π/N)·log 2` after scaling.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [garoufalidis-le-2011] https://doi.org/10.2140/gt.2011.15.2135
  -- Ref: [vanderveen2008] R. van der Veen, Proof of the volume conjecture for Whitehead chains, arXiv:math/0611181.

Archimedean step: T2 two_pi_log_borromean_le_level

The other archimedean statements of this file are one per module in the `BorromeanLevelCut/` chain; import `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.AbsTwoPiLogBorromeanSubVolLe` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨𝓑₃⟩_N ≤ 8G + (2π/N)·log N + 2·S(N) + 24·E(N)`. -/
theorem two_pi_log_borromean_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
      ≤ (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
          + 2 * borromeanSlack N + 24 * masterErr N := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
  have hne : (Finset.Icc (N / 2) (N - 1)).Nonempty :=
    ⟨N / 2, Finset.mem_Icc.mpr ⟨le_refl _, by omega⟩⟩
  obtain ⟨l₀, hl₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (borromeanTerm N)
  obtain ⟨hl₀1, hl₀2⟩ := Finset.mem_Icc.mp hl₀
  have hT0 : 0 < borromeanTerm N l₀ :=
    borromeanTerm_pos (by omega) (by omega) hl₀2
  have hsum : borromeanKashaev N ≤ (N:ℝ) * borromeanTerm N l₀ := by
    unfold borromeanKashaev
    calc ∑ i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N i
        ≤ ∑ _i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l₀ := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [← hEq]
          exact Finset.le_sup' (borromeanTerm N) hi
      _ = ((Finset.Icc (N / 2) (N - 1)).card : ℝ) * borromeanTerm N l₀ := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (N:ℝ) * borromeanTerm N l₀ := by
          have hcard : (Finset.Icc (N / 2) (N - 1)).card ≤ N := by
            rw [Nat.card_Icc]
            omega
          have hcard' : ((Finset.Icc (N / 2) (N - 1)).card : ℝ) ≤ (N:ℝ) := by
            exact_mod_cast hcard
          nlinarith [hT0]
  have hlogle : Real.log (borromeanKashaev N)
      ≤ Real.log N + Real.log (borromeanTerm N l₀) := by
    calc Real.log (borromeanKashaev N)
        ≤ Real.log ((N:ℝ) * borromeanTerm N l₀) :=
          Real.log_le_log (borromeanKashaev_pos N (by omega)) hsum
      _ = Real.log N + Real.log (borromeanTerm N l₀) :=
          Real.log_mul (ne_of_gt hNpos) hT0.ne'
  have hdev := abs_log_borromeanTerm_deviation (N := N) (l := l₀)
    (by omega) (by omega) hl₀2
  rw [abs_le] at hdev
  have hpsi := psi_le (N := N) (l := l₀) hN6 hl₀1 hl₀2
  have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
  calc (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
      ≤ (2 * π / N) * (Real.log N + Real.log (borromeanTerm N l₀)) := hmul
    _ = (2 * π / N) * Real.log N
        + 2 * ((π / N) * Real.log (borromeanTerm N l₀)) := by ring
    _ ≤ (2 * π / N) * Real.log N
        + 2 * ((8 * (-clausen (2 * ((l₀ : ℝ) * (π / N))) / 2)
            - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
            - 2 * (-clausen (2 * (((2 * l₀ + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
          + 12 * masterErr N) := by
        linarith [hdev.2]
    _ ≤ (2 * π / N) * Real.log N
        + 2 * ((4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N)
          + 12 * masterErr N) := by
        linarith [hpsi]
    _ = (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        + 2 * borromeanSlack N + 24 * masterErr N := by ring

end QOU.Knot.FigureEightVolume
