import QOU.Transcendental.Nuclear.NewtonShell

/-!
# `NewtonShell`, step 1 of 5: `measurable_shellWeight`

Split from `QOU.Transcendental.Nuclear.NewtonShell` so that each module carries one archimedean step.
The file's overview is in `NewtonShell.lean`. Statement and proof unchanged.

Archimedean step: T3 measurable_shellWeight
-/

open MeasureTheory Set Real
open scoped ENNReal
namespace QOU.Nuclear.FccBallCoulombLimit.Newton

theorem measurable_shellWeight (a : ℝ) : Measurable (shellWeight a) := by
  unfold shellWeight; fun_prop

end QOU.Nuclear.FccBallCoulombLimit.Newton
