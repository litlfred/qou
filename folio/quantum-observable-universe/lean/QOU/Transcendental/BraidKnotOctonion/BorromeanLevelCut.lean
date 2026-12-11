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
-/
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.VolBorromeanMemLevelCut

/-!
# BorromeanLevelCut

Archimedean step: T2 abs_two_pi_log_borromean_sub_vol_le

The earlier statements of this file are a chain of modules under
`BorromeanLevelCut/`, one archimedean statement each (`qou-lean-rules` §7e).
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
