import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.TwoPiLogWhiteheadSLe

/-!
# `WhiteheadSaddleClausen`, step 25 of 28: `devErr_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 devErr_nonneg
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- `devErr N ≥ 0` — every summand of the master error is nonnegative. -/
theorem devErr_nonneg (N : ℕ) : 0 ≤ devErr N := by
  have hpiN : (0 : ℝ) ≤ π / N := div_nonneg Real.pi_pos.le (Nat.cast_nonneg N)
  have hlog2 : (0 : ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h2 : (0 : ℝ) ≤ (π / N) * |Real.log (2 * Real.sin (π / N))| :=
    mul_nonneg hpiN (abs_nonneg _)
  have h3 : (0 : ℝ) ≤ 7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)) := by
    have hh : (0 : ℝ) ≤ (π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) :=
      mul_nonneg hpiN (by linarith [abs_nonneg (Real.log (2 * Real.sin (π / N)))])
    linarith
  simp only [devErr]
  linarith [abs_nonneg (-QOU.Knot.clausen (2 * (π / N)) / 2)]

end QOU.Knot.WhiteheadSaddle
