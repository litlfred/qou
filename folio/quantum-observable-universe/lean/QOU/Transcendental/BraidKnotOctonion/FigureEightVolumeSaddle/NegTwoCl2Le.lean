import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegCl2PiDivThreeLe

/-!
# `FigureEightVolumeSaddle`, step 9 of 10: `neg_two_Cl_2_le`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **E3 corollary — the saddle max bound.** For `x ∈ [0,1]`,
    `−2Cl₂(2πx) ≤ 2Cl₂(π/3)`: the continuum saddle functional is bounded by the
    figure-eight volume `Vol(4₁) = 2Cl₂(π/3)`. -/
theorem neg_two_Cl_2_le {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1) :
    -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * π * x) ≤ 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
  have hpi := Real.pi_pos
  have h := neg_Cl_2_pi_div_three_le (θ := 2 * π * x)
    ⟨by nlinarith [hx.1], by nlinarith [hx.2]⟩
  linarith

end QOU.Knot.FigureEightVolume
