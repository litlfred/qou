import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.LogKashaevSubVolBand
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `KashaevSharpBand`, step 6 of 6: `vol41_mem_sharp_level_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevSharpBand.lean`, which holds step 1.

Archimedean step: T2 vol41_mem_sharp_level_cut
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
