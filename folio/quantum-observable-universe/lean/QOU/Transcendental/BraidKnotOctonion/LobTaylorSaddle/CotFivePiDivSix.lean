import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.CosFivePiDivSix
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 6 of 7: `cot_five_pi_div_six`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cot_five_pi_div_six
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `cot(5π/6) = −√3` — the Hessian of the Kashaev exponent, up to `2N/π`. -/
theorem cot_five_pi_div_six :
    Real.cos (5 * π / 6) / Real.sin (5 * π / 6) = -Real.sqrt 3 := by
  rw [sin_five_pi_div_six, cos_five_pi_div_six]
  ring

end QOU.Knot.FigureEightVolume
