import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The arc lies above height `1/2` over `[-1/2, 1/2]`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 arc_ge
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The arc lies above height `1/2` over `[-1/2, 1/2]`. -/
theorem arc_ge {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) : 1 / 2 ≤ arc x :=
  Real.le_sqrt_of_sq_le (by linarith [one_sub_sq_ge hx])

end UpperPrimitive
