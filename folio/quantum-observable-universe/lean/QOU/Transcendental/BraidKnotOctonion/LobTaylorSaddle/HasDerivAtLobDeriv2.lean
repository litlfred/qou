import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 2 of 7: `hasDerivAt_Lob_deriv2`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_Lob_deriv2
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `Λ‴(t) = 1/sin²t` on `(0, π)`. -/
theorem hasDerivAt_Lob_deriv2 {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    HasDerivAt (fun s => -(Real.cos s / Real.sin s)) (1 / Real.sin t ^ 2) t := by
  have h := (MathlibExt.hasDerivAt_cos_div_sin
    (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi h0 hπ))).neg
  convert h using 1
  ring

end QOU.Knot.FigureEightVolume
