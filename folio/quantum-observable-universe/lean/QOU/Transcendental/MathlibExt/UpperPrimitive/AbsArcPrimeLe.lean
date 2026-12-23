import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The slope of the arc is at most `1` over `[-1/2, 1/2]`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 abs_arc'_le
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The slope of the arc is at most `1` over `[-1/2, 1/2]`. -/
theorem abs_arc'_le {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) : |arc' x| ≤ 1 := by
  have h1 : 1 / 2 ≤ √(1 - x ^ 2) := arc_ge hx
  rw [arc', abs_div, abs_neg, abs_of_pos (by linarith : 0 < √(1 - x ^ 2)), div_le_one (by linarith)]
  exact (abs_le.mpr hx).trans h1

end UpperPrimitive
