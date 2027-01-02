import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary
import QOU.Transcendental.MathlibExt.QPochhammerTheta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The kernel `1/(2 sinh (s/2)) - 1/s`: `norm_sinh_ge`

A step of `Kernel`.

Archimedean step: T3 norm_sinh_ge
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.FigureEightGrowth

/-- `1/(2 sinh (s/2)) - 1/s` -/
noncomputable def cschRem (s : ℂ) : ℂ := (2 * sinh (s / 2))⁻¹ - s⁻¹

theorem norm_sinh_ge (s : ℂ) (h : 0 ≤ s.re) : s.re ≤ ‖sinh s‖ := by
  have h1 : Real.sinh s.re ≤ ‖sinh s‖ := by
    rw [Real.sinh_eq, Complex.sinh, norm_div, Complex.norm_ofNat]
    have := norm_sub_norm_le (exp s) (exp (-s))
    rw [norm_exp, norm_exp, neg_re] at this
    linarith
  exact (Real.self_le_sinh_iff.2 h).trans h1

end MathlibExt.FigureEightGrowth
