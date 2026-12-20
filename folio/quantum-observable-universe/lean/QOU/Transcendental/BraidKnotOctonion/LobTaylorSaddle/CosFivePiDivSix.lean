import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.SinFivePiDivSix
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 5 of 7: `cos_five_pi_div_six`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cos_five_pi_div_six
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `cos(5π/6) = −√3/2`. -/
@[simp] theorem cos_five_pi_div_six : Real.cos (5 * π / 6) = -(Real.sqrt 3 / 2) := by
  rw [show (5 : ℝ) * π / 6 = π - π / 6 by ring, Real.cos_pi_sub,
    Real.cos_pi_div_six]

end QOU.Knot.FigureEightVolume
