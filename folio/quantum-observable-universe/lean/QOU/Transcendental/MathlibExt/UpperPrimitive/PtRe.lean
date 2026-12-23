import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The real part of `pt x t`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 pt_re
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The real part of `pt x t`. -/
theorem pt_re (x t : ℝ) : (pt x t).re = x := by simp [pt]

end UpperPrimitive
