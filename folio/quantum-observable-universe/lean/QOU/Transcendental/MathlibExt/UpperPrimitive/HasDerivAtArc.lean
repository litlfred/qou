import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The derivative of the arc

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 hasDerivAt_arc
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- Its derivative. -/
noncomputable def arc' (x : ℝ) : ℝ := -x / √(1 - x ^ 2)

/-- The derivative of the arc. -/
theorem hasDerivAt_arc {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) :
    HasDerivAt arc (arc' x) x := by
  have h0 : (1 - x ^ 2) ≠ 0 := by linarith [one_sub_sq_ge hx]
  have := (((hasDerivAt_id x).pow 2).const_sub 1).sqrt h0
  refine this.congr_deriv ?_
  have h2 : (2 : ℝ) ≠ 0 := two_ne_zero
  simp only [arc', id, Pi.pow_apply, Nat.cast_ofNat, Nat.add_one_sub_one, pow_one, mul_one]
  rw [← mul_neg, mul_div_mul_left _ _ h2]

end UpperPrimitive
