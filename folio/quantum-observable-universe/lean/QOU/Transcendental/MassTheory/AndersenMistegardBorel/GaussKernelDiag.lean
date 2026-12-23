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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `gaussKernel_diag`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- `gaussKernel` along the diagonal is a Gaussian -/
theorem gaussKernel_diag {P : ℕ} (hP : P ≠ 0) (k : ℕ) (z : ℂ) : gaussKernel P k ((1 + I) * z) = exp (-(k * z ^ 2 / (π * P))) := by
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  rw [gaussKernel]; congr 1; field_simp
  linear_combination (k * z ^ 2 * (I + 2)) * I_sq

end QOU.Mass.AndersenMistegard
