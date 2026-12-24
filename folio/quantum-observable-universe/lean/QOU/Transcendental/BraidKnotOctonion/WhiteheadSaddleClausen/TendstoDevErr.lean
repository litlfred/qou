import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.ClausenDiffLeShift

/-!
# `WhiteheadSaddleClausen`, step 20 of 28: `tendsto_devErr`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T2 tendsto_devErr
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- The `abs_deviation_le` master error as a named sequence (= `tendsto_master_error`). -/
noncomputable def devErr (N : ℕ) : ℝ :=
  |(-QOU.Knot.clausen (2 * (π / N)) / 2)| + (π / N) * |Real.log (2 * Real.sin (π / N))|
    + 7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2))

theorem tendsto_devErr : Filter.Tendsto devErr Filter.atTop (nhds 0) :=
  QOU.Knot.tendsto_master_error

end QOU.Knot.WhiteheadSaddle
