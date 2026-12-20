import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-
  THE SHARP-ORDER LEVEL BAND for the two-tetrahedron (Kashaev) state sum of 4₁.

  `KashaevLevelCut` gives, at each level `N`, a cut for `Vol(4₁)` of width
  `O(log N / N)`.  That width is set by the crude upper envelope
  `⟨4₁⟩_N ≤ N · max_k g_k`, which throws away the Gaussian shape of the peak.
  This file uses the peak and its Gaussian tails instead
  (`KashaevLogAsymptotic.log_kashaev_le`, `le_log_kashaev`,
  `log_kashaevProd_argmax`), at concrete split points, and gets

      c_N − e_N + log m_N − 1  ≤  log ⟨4₁⟩_N − N·Vol(4₁)/2π  ≤  c_N + e_N + log C_N

  for every `N ≥ 36`, with

      c_N = log(2N sin θ*) + (π/6N)·cot θ*,     θ* = ⌊5N/6⌋·π/N,
      e_N = the explicit `O(1/N)` error of `log_kashaevProd_argmax`,
      m_N = ⌊√⌊N/6⌋⌋,     C_N = kashaevUpperConst N ⌊(2N+5)/3⌋.

  Everything is explicit.  The band has width `O(1)` in `log ⟨4₁⟩_N`
  (`log C_N − log m_N` tends to `log(2.6·e) ≈ 2`), so after multiplying by
  `2π/N` it is `O(1/N)`: a hundred times tighter than the level cut at
  `N = 3072` (probe `computations/probes/kashaev_level_cut/sharp_band_table.py`).
  It also sees the `N^{3/2}` of Andersen–Hansen: `c_N ≈ log N`, `log m_N` and
  `log C_N` both `≈ ½ log N`.

  THE TETRAHEDRA.  `vol41_eq_two_regular_tetrahedra`:
  `Vol(4₁) = 2 · 3Λ(π/3)`, two regular ideal tetrahedra; `peak_main_eq_vol`:
  the leading term `−(2N/π)·Λ(5π/6)` of `log g_{k*}` is `N·Vol(4₁)/2π`.

  THE EXACT CONSTANT.  `3^{−1/4}` is proved in `KashaevConstant.lean`
  (`tendsto_kashaev_constant`: `⟨4₁⟩_N / (N^{3/2} e^{N·Vol/2π}) → 3^{−1/4}`), by
  instantiating `KashaevFullSum.abs_kashaev_sub_model_le` at `W = ⌊N^{5/8}⌋`.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.

  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555

Archimedean step: T2 vol41_eq_two_regular_tetrahedra

The other archimedean statements of this file are one per module in the `KashaevSharpBand/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.Vol41MemSharpLevelCut` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Two regular ideal tetrahedra.**  `Vol(4₁) = 2 · (3Λ(π/3))`. -/
theorem vol41_eq_two_regular_tetrahedra : VOL_4_1 = 2 * (3 * Lob (π / 3)) := by
  have h := three_Lob_pi_div_three
  unfold Lob
  show 2 * Cl_2 (π / 3) = _
  rw [h]

/-- The saddle grid angle `θ* = ⌊5N/6⌋·π/N`. -/
noncomputable def saddleAngle (N : ℕ) : ℝ := ((5 * N / 6 : ℕ) : ℝ) * π / N

/-- The centre correction `c_N = log(2N sin θ*) + (π/6N)·cot θ*`. -/
noncomputable def bandCentre (N : ℕ) : ℝ :=
  Real.log (2 * N * Real.sin (saddleAngle N))
    + (π / (6 * N)) * (Real.cos (saddleAngle N) / Real.sin (saddleAngle N))

/-- The explicit error `e_N` of `log_kashaevProd_argmax` (the same expression). -/
noncomputable def bandPeakErr (N : ℕ) : ℝ :=
  2 * (1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2 / (12 * Real.sin (saddleAngle N) ^ 2))
  + (2 * (N : ℝ) / π) * (Real.sqrt 3 * (π / N) ^ 2 / 2 + 4 * (π / N) ^ 3 / 6)

/-- The lower split point `m_N = ⌊√⌊N/6⌋⌋` (inside the Gaussian window). -/
def bandLowerIndex (N : ℕ) : ℕ := Nat.sqrt (N / 6)

/-- The upper split point `w_N = ⌊(2N+5)/3⌋` (inside the secant region). -/
def bandUpperSplit (N : ℕ) : ℕ := (2 * N + 5) / 3

end QOU.Knot.FigureEightVolume
