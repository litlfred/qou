/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Residues along horizontal lines

Archimedean step: T3 `exp_mul_inv_one_sub_exp`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The factor divided by `x`. -/
theorem exp_mul_inv_one_sub_exp (α : ℂ) (x : ℂ) : exp (α * x) * (1 - exp (-2 * x))⁻¹ = x⁻¹ * bernoulliFactor α x := by
  have := sub_smul_dslope (fun x : ℂ => 1 - exp (-2 * x)) 0 x
  simp only [smul_eq_mul, sub_zero, mul_zero, exp_zero, sub_self] at this
  rw [← this, bernoulliFactor, mul_inv]; ring

end Complex.LineResidue
