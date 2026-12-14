import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LobPiDivFour

/-!
# `WhiteheadSharpBand`, step 17 of 24: `Lob_three_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T1 Lob_three_pi_div_four
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `Λ(3π/4) = −G/2`. -/
theorem Lob_three_pi_div_four : Lob (3 * π / 4) = -Cl_2 (π / 2) / 2 := by
  unfold Lob
  rw [show 2 * (3 * π / 4) = 2 * π - π / 2 by ring, Cl_2_two_pi_sub]

end QOU.Knot.FigureEightVolume
