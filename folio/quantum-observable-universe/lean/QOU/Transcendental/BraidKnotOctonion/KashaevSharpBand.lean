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
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.LogKashaevSubVolBand

/-!
# KashaevSharpBand

Archimedean step: T2 vol41_mem_sharp_level_cut

The earlier statements of this file are a chain of modules under
`KashaevSharpBand/`, one archimedean statement each (`qou-lean-rules` §7e).
-/
namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The same band on the volume scale.**  Multiplying by `2π/N`:
    `Vol(4₁)` lies within `(2π/N)·(band)` of `(2π/N)·(log ⟨4₁⟩_N − c_N)`. -/
theorem vol41_mem_sharp_level_cut {N : ℕ} (hN : 36 ≤ N) :
    (2 * π / N) * (Real.log (kashaev N) - bandCentre N - bandPeakErr N
        - Real.log (kashaevUpperConst N (bandUpperSplit N))) ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / N) * (Real.log (kashaev N) - bandCentre N + bandPeakErr N
          - Real.log (bandLowerIndex N) + 1) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hl, hu⟩ := log_kashaev_sub_vol_band hN
  have hk : (2 * π / N) * ((N : ℝ) * VOL_4_1 / (2 * π)) = VOL_4_1 := by
    field_simp
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (kashaev N) - bandCentre N - bandPeakErr N
          - Real.log (kashaevUpperConst N (bandUpperSplit N))
          ≤ (N : ℝ) * VOL_4_1 / (2 * π) by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show (N : ℝ) * VOL_4_1 / (2 * π)
          ≤ Real.log (kashaev N) - bandCentre N + bandPeakErr N
            - Real.log (bandLowerIndex N) + 1 by linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
