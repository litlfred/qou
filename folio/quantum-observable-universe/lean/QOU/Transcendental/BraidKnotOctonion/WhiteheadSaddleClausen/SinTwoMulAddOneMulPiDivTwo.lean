import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.SaddleIntegral

/-!
# `WhiteheadSaddleClausen`, step 8 of 28: `sin_two_mul_add_one_mul_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T1 sin_two_mul_add_one_mul_pi_div_two
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- `sin((2k+1)·(π/2)) = (-1)^k` (induction; each step adds `π`, `sin_add_pi`). -/
theorem sin_two_mul_add_one_mul_pi_div_two (k : ℕ) :
    Real.sin ((2 * (k : ℝ) + 1) * (π / 2)) = (-1 : ℝ) ^ k := by
  induction k with
  | zero =>
    simp only [Nat.cast_zero, mul_zero, zero_add, one_mul, Real.sin_pi_div_two, pow_zero]
  | succ m ih =>
    have hstep : (2 * ((m : ℝ) + 1) + 1) * (π / 2)
        = (2 * (m : ℝ) + 1) * (π / 2) + π := by ring
    push_cast
    rw [hstep, Real.sin_add_pi, ih]
    ring

end QOU.Knot.WhiteheadSaddle
