import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.BandLowerIndexSpec
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `KashaevSharpBand`, step 5 of 6: `log_kashaev_sub_vol_band`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevSharpBand.lean`, which holds step 1.

Archimedean step: T2 log_kashaev_sub_vol_band
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The sharp-order level band.**  For every `N ≥ 36`,
    `c_N − e_N + log m_N − 1 ≤ log ⟨4₁⟩_N − N·Vol(4₁)/2π ≤ c_N + e_N + log C_N`. -/
theorem log_kashaev_sub_vol_band {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  have hN6 : 6 ≤ N := by omega
  have hpk := abs_le.mp (abs_log_peak_sub_vol_le hN6)
  obtain ⟨hm1, hm, hsq⟩ := bandLowerIndex_spec hN6
  have hlo := le_log_kashaev hN6 hm1 hm hsq
  have hup := log_kashaev_le (N := N) (w := bandUpperSplit N) hN6
    (by unfold bandUpperSplit; omega) (by unfold bandUpperSplit; omega)
    (by unfold bandUpperSplit; omega) (by unfold bandUpperSplit; omega)
  constructor <;> linarith [hpk.1, hpk.2]

end QOU.Knot.FigureEightVolume
