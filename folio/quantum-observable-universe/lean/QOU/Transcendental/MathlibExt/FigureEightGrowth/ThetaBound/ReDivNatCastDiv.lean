import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaBound.SummableExpSqSubAbs

/-!
# A bound for three infinite products by Poisson summation: `re_div_natCast_div`

A step of `ThetaBound`.

Archimedean step: T3 re_div_natCast_div
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm tri)
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

theorem re_div_natCast_div (z ξ : ℂ) (N : ℕ) :
    (z / (ξ / N)).re = N / ‖ξ‖ ^ 2 * (z * conj ξ).re := by
  have : z / (ξ / N) = ((N / ‖ξ‖ ^ 2 : ℝ) : ℂ) * (z * conj ξ) := by
    rw [div_div_eq_mul_div, div_eq_mul_inv, Complex.inv_def, Complex.normSq_eq_norm_sq]
    push_cast; ring
  rw [this, Complex.re_ofReal_mul]

end MathlibExt.FigureEightGrowth
