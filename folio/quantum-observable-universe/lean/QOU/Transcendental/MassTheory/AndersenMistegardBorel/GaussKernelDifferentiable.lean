/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `gaussKernel_differentiable`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- The kernel is entire. -/
theorem gaussKernel_differentiable (P k : ℕ) : Differentiable ℂ (gaussKernel P k) := by
  unfold gaussKernel; simp only [div_eq_mul_inv]; fun_prop

end QOU.Mass.AndersenMistegard
