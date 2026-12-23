import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The reflection `x ↦ -x` of the arc is the inversion `z ↦ -1/z`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 pt_neg
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

/-- The reflection `x ↦ -x` of the arc is the inversion `z ↦ -1/z`. -/
theorem pt_neg {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) :
    pt (-x) 0 = -1 / pt x 0 ∧ pt (-x) 0 = -conj (pt x 0) := by
  have h3 : ((arc x : ℝ) : ℂ) ^ 2 = 1 - x ^ 2 := by
    rw [← ofReal_pow, arc, Real.sq_sqrt (by linarith [one_sub_sq_ge hx])]; norm_num
  have h0 : pt x 0 ≠ 0 := fun h => by
    have := congrArg im h
    rw [pt_im, zero_im] at this; linarith [arc_ge hx]
  have ha : arc (-x) = arc x := by rw [arc, neg_sq]; rfl
  refine ⟨?_, ?_⟩
  · rw [eq_div_iff h0, pt, pt, ha]; push_cast
    linear_combination -h3 + ((arc x : ℝ) : ℂ) ^ 2 * I_sq
  · rw [pt, pt, ha]; simp; ring

end QOU.Transcendental.Zeta.Haberland
