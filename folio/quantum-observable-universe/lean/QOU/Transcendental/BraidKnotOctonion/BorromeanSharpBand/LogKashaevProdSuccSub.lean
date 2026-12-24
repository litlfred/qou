import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogBorromeanTermEqKashaev

/-!
# `BorromeanSharpBand`, step 3 of 26: `log_kashaevProd_succ_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_kashaevProd_succ_sub
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `log g_{k+1} − log g_k = 2 log(2 sin((k+1)h))`. -/
theorem log_kashaevProd_succ_sub {N k : ℕ} (hk : k + 1 < N) :
    Real.log (kashaevProd N (k + 1)) - Real.log (kashaevProd N k)
      = 2 * Real.log (2 * Real.sin (((k + 1 : ℕ) : ℝ) * (π / N))) := by
  rw [log_kashaevProd hk, log_kashaevProd (by omega),
    Finset.sum_Icc_succ_top (by omega)]
  ring

end QOU.Knot.FigureEightVolume
