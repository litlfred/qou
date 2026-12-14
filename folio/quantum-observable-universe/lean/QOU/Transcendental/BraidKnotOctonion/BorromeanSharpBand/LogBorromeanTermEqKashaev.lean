import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.SumLogTwoSinFull

/-!
# `BorromeanSharpBand`, step 2 of 26: `log_borromeanTerm_eq_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 log_borromeanTerm_eq_kashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Exact term identity.**  `log T_l = 4 log g_l − log g_{2l+1−N} − 2 log N`. -/
theorem log_borromeanTerm_eq_kashaev {N l : ℕ} (hN : 2 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hlN : l < N) :
    Real.log (borromeanTerm N l)
      = 4 * Real.log (kashaevProd N l) - Real.log (kashaevProd N (2 * l + 1 - N))
        - 2 * Real.log N := by
  rw [log_borromeanTerm (by omega) hsurv hlN (by omega), sum_log_two_sin_full hN,
    log_kashaevProd hlN, log_kashaevProd (by omega)]
  ring

end QOU.Knot.FigureEightVolume
