import QOU.Transcendental.Bridges.Periods.ComplexLog.ValueEqRightOfOverlap
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `ComplexLog`, step 6 of 7: `arg_eq_value_top_of_re_pos`

Split from `QOU.Transcendental.Bridges.Periods.ComplexLog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 arg_eq_value_top_of_re_pos
-/


namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex


/-- **Bridge on the first quadrant.** For rationals `a, b > 0`, `arg (a + bi)` is
also the real value of the top-patch tower. -/
theorem arg_eq_value_top_of_re_pos (z : ℚ × ℚ) (ha : 0 < z.1) (hb : 0 < z.2) :
    arg ((z.1 : ℂ) + (z.2 : ℂ) * I) = value (argStep ArgPatch.top z) := by
  rw [value_eq_right_of_overlap ArgPatch.top z hb ha rfl, arg_eq_value_right z ha]


end QOU.Transcendental.Bridges.Periods.ComplexLog
