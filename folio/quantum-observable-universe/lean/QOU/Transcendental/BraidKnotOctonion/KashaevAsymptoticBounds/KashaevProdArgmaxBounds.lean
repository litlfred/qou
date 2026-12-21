import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev

/-!
# `KashaevAsymptoticBounds`, step 2 of 3: `kashaevProd_argmax_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_argmax_bounds
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **The peak term, bracketed.**  `g_{k*} = e^{log g_{k*}}`, and step 7
brackets the exponent. -/
theorem kashaevProd_argmax_bounds {N : ℕ} (hN : 6 ≤ N) :
    Real.exp (peakLogMain N - peakLogErr N) ≤ kashaevProd N (5 * N / 6)
      ∧ kashaevProd N (5 * N / 6) ≤ Real.exp (peakLogMain N + peakLogErr N) := by
  have hpos := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hd := abs_le.mp (abs_log_kashaevProd_argmax_le hN)
  constructor
  · calc Real.exp (peakLogMain N - peakLogErr N)
        ≤ Real.exp (Real.log (kashaevProd N (5 * N / 6))) :=
          Real.exp_le_exp.mpr (by linarith [hd.1])
      _ = kashaevProd N (5 * N / 6) := Real.exp_log hpos
  · calc kashaevProd N (5 * N / 6)
        = Real.exp (Real.log (kashaevProd N (5 * N / 6))) := (Real.exp_log hpos).symm
      _ ≤ Real.exp (peakLogMain N + peakLogErr N) :=
          Real.exp_le_exp.mpr (by linarith [hd.2])


end QOU.Knot.FigureEightVolume
