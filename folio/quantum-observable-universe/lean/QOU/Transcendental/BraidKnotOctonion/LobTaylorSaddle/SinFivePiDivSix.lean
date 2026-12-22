import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle.AbsLobTaylorTwo
import QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle

/-!
# `LobTaylorSaddle`, step 4 of 7: `sin_five_pi_div_six`

Split from `QOU.Transcendental.BraidKnotOctonion.LobTaylorSaddle` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_five_pi_div_six
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 3 — at the saddle `θ* = 5π/6` -/

/-- `sin(5π/6) = 1/2` — the saddle condition `2 sin θ* = 1`, at the point
`saddle_forces_cot` singles out in `(π/2, π)`. -/
@[simp] theorem sin_five_pi_div_six : Real.sin (5 * π / 6) = 1 / 2 := by
  rw [show (5 : ℝ) * π / 6 = π - π / 6 by ring, Real.sin_pi_sub,
    Real.sin_pi_div_six]

end QOU.Knot.FigureEightVolume
