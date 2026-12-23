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

Archimedean step: T3 `sinh_add_int`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `sinh (iπm + u) = (-1)ᵐ sinh u`. -/
theorem sinh_add_int (m : ℤ) (u : ℂ) : sinh (m * π * I + u) = (-1) ^ m * sinh u := by
  have h1 : sinh (m * π * I) = 0 := by rw [sinh_mul_I]; simp [sin_int_mul_pi]
  have h2 : cosh (m * π * I) = (-1) ^ m := by rw [cosh_mul_I]; have := congrArg ofReal (Real.cos_add_int_mul_pi 0 m); push_cast at this; simpa using this
  rw [sinh_add, h1, h2]; ring

end Complex.LineResidue
