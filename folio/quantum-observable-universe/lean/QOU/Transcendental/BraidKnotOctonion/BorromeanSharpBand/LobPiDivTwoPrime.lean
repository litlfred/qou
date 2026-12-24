import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.PeakMulLeBorromeanKashaev

/-!
# `BorromeanSharpBand`, step 23 of 26: `Lob_pi_div_two'`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T1 Lob_pi_div_two'
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 5 — the peak value -/

theorem Lob_pi_div_two' : Lob (π / 2) = 0 := by
  unfold Lob; rw [show 2 * (π / 2) = π by ring, Cl_2_pi]; norm_num

end QOU.Knot.FigureEightVolume
