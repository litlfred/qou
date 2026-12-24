import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.SinTwoMulAddOneMulPiDivTwo

/-!
# `WhiteheadSaddleClausen`, step 9 of 28: `sin_odd_index_vanish`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T1 sin_odd_index_vanish
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- The odd-indexed `Cl_2`-series term (series index `j = 2k+1`) has vanishing
    sine: `sin(((2k+1)+1)·(π/2)) = sin((k+1)π) = 0`. These are the terms dropped
    by the even/odd split in `catalanG_eq_clausen_pi_div_two`. -/
theorem sin_odd_index_vanish (k : ℕ) :
    Real.sin (((2 * (k : ℝ) + 1) + 1) * (π / 2)) = 0 := by
  have h : ((2 * (k : ℝ) + 1) + 1) * (π / 2) = ((k + 1 : ℕ) : ℝ) * π := by
    push_cast; ring
  rw [h, Real.sin_nat_mul_pi]

end QOU.Knot.WhiteheadSaddle
