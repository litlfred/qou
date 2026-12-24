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
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# Residues along horizontal lines

Archimedean step: T3 `sinh_eq_mul_dslope`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `sinh u` divided by `u`. -/
theorem sinh_eq_mul_dslope (u : ℂ) : sinh u = u * dslope sinh 0 u := by
  have := sub_smul_dslope sinh 0 u
  simp only [smul_eq_mul, sub_zero, sinh_zero] at this
  exact this.symm

end Complex.LineResidue
