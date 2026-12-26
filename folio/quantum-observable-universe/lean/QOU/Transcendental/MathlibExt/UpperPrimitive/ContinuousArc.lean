import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The arc is continuous

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 continuous_arc
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The arc is continuous. -/
theorem continuous_arc : Continuous arc := by unfold arc; fun_prop

end UpperPrimitive
