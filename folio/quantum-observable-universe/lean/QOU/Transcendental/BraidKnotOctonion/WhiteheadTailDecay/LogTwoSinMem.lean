import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.AbsSubLeOfHasDerivAt

/-!
# `WhiteheadTailDecay`, step 15 of 17: `log_two_sin_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 log_two_sin_mem
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

theorem log_two_sin_mem {θ : ℝ} (h1 : π / 6 ≤ θ) (h2 : θ ≤ 5 * π / 6) :
    0 ≤ Real.log (2 * Real.sin θ) ∧ Real.log (2 * Real.sin θ) ≤ 1 := by
  have hs := sin_ge_half h1 h2
  have hs1 := Real.sin_le_one θ
  constructor
  · exact Real.log_nonneg (by linarith)
  · have : Real.log (2 * Real.sin θ) ≤ Real.log 2 := Real.log_le_log (by linarith) (by linarith)
    have := Real.log_lt_sub_one_of_pos (x := 2) (by norm_num) (by norm_num)
    linarith

end QOU.Knot.WhiteheadInner
