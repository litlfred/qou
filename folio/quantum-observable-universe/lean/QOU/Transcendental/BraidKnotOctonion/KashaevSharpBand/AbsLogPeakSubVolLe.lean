import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.PeakMainEqVol
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `KashaevSharpBand`, step 3 of 6: `abs_log_peak_sub_vol_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevSharpBand.lean`, which holds step 1.

Archimedean step: T2 abs_log_peak_sub_vol_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `log g_{k*}` against `N·Vol/2π + c_N`, with error `e_N`. -/
theorem abs_log_peak_sub_vol_le {N : ℕ} (hN : 6 ≤ N) :
    |Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + bandCentre N)|
      ≤ bandPeakErr N := by
  have h := log_kashaevProd_argmax hN
  rw [← peak_main_eq_vol N]
  unfold bandCentre bandPeakErr saddleAngle
  convert h using 2
  ring

end QOU.Knot.FigureEightVolume
