import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtRe
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The elliptic point `ρ = e^{2πi/3}` is the left end of the arc

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 neg_inv_pt
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

/-- The elliptic point `ρ = e^{2πi/3}` is the left end of the arc. -/
theorem neg_inv_pt : -1 / pt (-(1 / 2)) 0 = pt (-(1 / 2)) 0 + 1 := by
  have h0 : pt (-(1 / 2)) 0 ≠ 0 := fun h => by
    have := congrArg re h; rw [pt_re] at this; norm_num at this
  have h3 : ((√(3 / 4) : ℝ) : ℂ) ^ 2 = 3 / 4 := by
    rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have ha : arc (-(1 / 2)) = √(3 / 4) := by rw [arc]; norm_num
  rw [div_eq_iff h0, pt, ha]
  push_cast
  linear_combination h3 - ((√(3 / 4) : ℝ) : ℂ) ^ 2 * I_sq

end QOU.Transcendental.Zeta.Haberland
