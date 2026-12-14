import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.CosSubSinEq

/-!
# `WhiteheadTailDecay`, step 6 of 17: `one_le_two_sin_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 one_le_two_sin_pi_div_four
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

theorem one_le_two_sin_pi_div_four : 1 ≤ 2 * Real.sin (π / 4) := by
  rw [Real.sin_pi_div_four]
  have h : (1 : ℝ) ≤ √2 := by
    rw [show (1 : ℝ) = √1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
  linarith

end QOU.Knot.WhiteheadInner
