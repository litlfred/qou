import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.FourLeKashaevUpperConst
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic

/-!
# `KashaevLogAsymptotic`, step 7 of 8: `log_kashaev_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_kashaev_le
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- **`⟨4₁⟩_N` from above, additively.** -/
theorem log_kashaev_le {N w : ℕ} (hN : 6 ≤ N) (hw1 : 6 * w ≤ 5 * N)
    (hw2 : 2 * N + 3 ≤ 3 * w) (hwk : w ≤ 5 * N / 6) (hD : 2 ≤ 5 * N / 6 - w) :
    Real.log (kashaev N)
      ≤ Real.log (kashaevProd N (5 * N / 6)) + Real.log (kashaevUpperConst N w) := by
  have hg := kashaevProd_argmax_pos hN
  have hC : (0 : ℝ) < kashaevUpperConst N w := by
    have := four_le_kashaevUpperConst hN hD
    linarith
  have hK := kashaev_le_argmax_mul hN hw1 hw2 hwk hD
  have hKC : kashaev N ≤ kashaevProd N (5 * N / 6) * kashaevUpperConst N w := by
    unfold kashaevUpperConst
    exact hK
  have h := Real.log_le_log (kashaev_pos N (by omega)) hKC
  rwa [Real.log_mul (ne_of_gt hg) (ne_of_gt hC)] at h

end QOU.Knot.FigureEightVolume
