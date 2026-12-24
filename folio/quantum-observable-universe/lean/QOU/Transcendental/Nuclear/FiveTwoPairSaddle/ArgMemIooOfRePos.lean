import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.TwoPiSubTwoArg

/-!
# `FiveTwoPairSaddle`, step 8 of 13: `arg_mem_Ioo_of_re_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 arg_mem_Ioo_of_re_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `Re y > 0` and `Im y > 0` put `arg y` in `(0, π/2)`, hence `−C ∈ (π, 2π)`. -/
theorem arg_mem_Ioo_of_re_pos {y : ℂ} (hre : 0 < y.re) (him : 0 < y.im) :
    0 < y.arg ∧ y.arg < Real.pi / 2 := by
  refine ⟨(arg_mem_pos him).1, ?_⟩
  have := abs_arg_lt_of_re_pos hre
  rw [abs_lt] at this
  exact this.2

end QOU.QBeta.FiveTwoDeformedSaddle
