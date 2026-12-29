import QOU.Transcendental.Nuclear.NewtonShell.MeasurableShellWeight

/-!
# `NewtonShell`, step 2 of 5: `measurable_newton`

Split from `QOU.Transcendental.Nuclear.NewtonShell` so that each module carries one archimedean step.
The file's overview is in `NewtonShell.lean`. Statement and proof unchanged.

Archimedean step: T3 measurable_newton
-/

open MeasureTheory Set Real
open scoped ENNReal
namespace QOU.Nuclear.FccBallCoulombLimit.Newton

theorem measurable_newton (x : E3) : Measurable fun y : E3 => 1 / ‖x - y‖ := by fun_prop

end QOU.Nuclear.FccBallCoulombLimit.Newton
