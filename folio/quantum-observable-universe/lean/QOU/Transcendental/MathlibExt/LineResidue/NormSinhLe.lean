/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# Residues along horizontal lines

Archimedean step: T3 `norm_sinh_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `|sinh v| ≤ e^{|Re v|}`. -/
theorem norm_sinh_le (v : ℂ) : ‖sinh v‖ ≤ Real.exp |v.re| := by
  rw [sinh, norm_div, norm_ofNat, div_le_iff₀ two_pos]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_exp, norm_exp, neg_re]
  have h1 := Real.exp_le_exp.2 (le_abs_self v.re)
  have h2 := Real.exp_le_exp.2 (neg_le_abs v.re)
  linarith

end Complex.LineResidue
