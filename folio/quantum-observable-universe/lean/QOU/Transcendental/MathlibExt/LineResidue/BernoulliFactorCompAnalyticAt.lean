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
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Residues along horizontal lines

Archimedean step: T3 `bernoulliFactor_comp_analyticAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The factor in the variable `ku`. -/
theorem bernoulliFactor_comp_analyticAt (α : ℂ) (k : ℂ) : AnalyticAt ℂ (fun u => bernoulliFactor α (k * u)) 0 :=
  AnalyticAt.comp (g := bernoulliFactor α) (f := fun u : ℂ => k * u) (by show AnalyticAt ℂ _ (k * 0); rw [mul_zero]; exact bernoulliFactor_analyticAt α) (by fun_prop)

end Complex.LineResidue
