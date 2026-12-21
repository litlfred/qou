import QOU.Transcendental.EightEighteenHabiroSign.GoldenQuadraticNeg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Real.Sqrt

/-!
# `EightEighteenHabiroSign`, step 3 of 4: `cos_two_pi_div_five`

Split from `QOU.Transcendental.EightEighteenHabiroSign` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_two_pi_div_five
-/


namespace QOU.Knot.EightEighteen

open Real


/-- `cos (2π/5) = (√5 − 1)/4`. -/
theorem cos_two_pi_div_five : Real.cos (2 * π / 5) = (Real.sqrt 5 - 1) / 4 := by
  have h := Real.cos_pi_div_five
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  rw [show 2 * π / 5 = 2 * (π / 5) by ring, Real.cos_two_mul, h]
  ring_nf
  rw [h5]
  ring


end QOU.Knot.EightEighteen
