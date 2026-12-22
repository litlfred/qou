import QOU.Transcendental.Bridges.Periods.ComplexLog.ArgEqValueRight
import QOU.Core.ArgAtlas
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `ComplexLog`, step 4 of 7: `log_im_eq_value_right`

Split from `QOU.Transcendental.Bridges.Periods.ComplexLog` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_im_eq_value_right
-/


namespace QOU.Transcendental.Bridges.Periods.ComplexLog

open QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.ArgAtlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation
open QOU.Transcendental.Bridges.Periods.Arctan QOU.Transcendental.Bridges.Periods.Pi
open Filter Complex


/-- **Bridge.** For rationals `a > 0` and `b`, the imaginary part of the principal
logarithm of `a + bi` is the real value of the right-patch tower. -/
theorem log_im_eq_value_right (z : ℚ × ℚ) (hz : 0 < z.1) :
    (log ((z.1 : ℂ) + (z.2 : ℂ) * I)).im = value (argStep ArgPatch.right z) := by
  rw [log_im, arg_eq_value_right z hz]


end QOU.Transcendental.Bridges.Periods.ComplexLog
