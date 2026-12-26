import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The slope of the arc is continuous over `[-1/2, 1/2]`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 continuousOn_arc'
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The slope of the arc is continuous over `[-1/2, 1/2]`. -/
theorem continuousOn_arc' : ContinuousOn arc' (Icc (-(1 / 2)) (1 / 2)) := by
  unfold arc'
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => ?_
  have : 1 / 2 ≤ √(1 - x ^ 2) := arc_ge hx
  linarith

end UpperPrimitive
