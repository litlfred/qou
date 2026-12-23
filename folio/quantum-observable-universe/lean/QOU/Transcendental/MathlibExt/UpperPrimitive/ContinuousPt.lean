import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The coordinates `(x, t)` are continuous

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 continuous_pt
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The coordinates `(x, t)` are continuous. -/
theorem continuous_pt : Continuous fun p : ℝ × ℝ => pt p.1 p.2 := by
  unfold pt; have := continuous_arc; fun_prop

end UpperPrimitive
