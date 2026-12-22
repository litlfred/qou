import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2Le

/-!
# `FigureEightVolumeSaddle`, step 10 of 10: `neg_two_Cl_2_at_five_sixths`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **E3 corollary — the saddle max is attained at `x = 5/6`.**
    `−2Cl₂(2π·(5/6)) = 2Cl₂(π/3)` — the Kashaev saddle location. -/
theorem neg_two_Cl_2_at_five_sixths :
    -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * π * (5 / 6)) = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
  have h := QOU.Knot.Cl_2_two_pi_sub (π / 3)
  rw [show 2 * π * (5 / 6 : ℝ) = 2 * π - π / 3 by ring, h]
  ring

end QOU.Knot.FigureEightVolume
