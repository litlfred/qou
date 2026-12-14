import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.PeakMulLeWhiteheadKashaev

/-!
# `WhiteheadSharpBand`, step 15 of 24: `one_div_sin_sq_le_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 one_div_sin_sq_le_four
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 5 — the peak value -/

/-- `1/sin²x ≤ 4` on `[π/6, 5π/6]`. -/
theorem one_div_sin_sq_le_four {x : ℝ} (h1 : π / 6 ≤ x) (h2 : x ≤ 5 * π / 6) :
    1 / Real.sin x ^ 2 ≤ 4 := by
  have hpi := Real.pi_pos
  have hs : 1 / 2 ≤ Real.sin x := by
    rw [← Real.sin_pi_div_six]
    rcases le_total x (π / 2) with hx | hx
    · exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) hx h1
    · rw [← Real.sin_pi_sub x]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have hs2 : 1 / 4 ≤ Real.sin x ^ 2 := by nlinarith
  rw [div_le_iff₀ (by linarith)]
  linarith

end QOU.Knot.FigureEightVolume
