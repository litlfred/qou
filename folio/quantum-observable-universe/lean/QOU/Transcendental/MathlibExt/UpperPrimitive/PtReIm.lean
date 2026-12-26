import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The coordinates of the point `pt x t`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 pt_re_im
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- The height of the unit circle over `x`. -/
noncomputable def arc (x : ℝ) : ℝ := √(1 - x ^ 2)

/-- The point at height `t` above the arc. -/
noncomputable def pt (x t : ℝ) : ℂ := x + (arc x + t : ℝ) * I

/-- The coordinates of `pt x t`. -/
theorem pt_re_im (x t : ℝ) : (pt x t).re = x ∧ (pt x t).im = arc x + t := by simp [pt]

end UpperPrimitive
