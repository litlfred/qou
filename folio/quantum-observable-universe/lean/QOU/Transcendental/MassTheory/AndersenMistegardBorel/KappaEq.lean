/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `kappa_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- `κ = (1+i)√(πP)`. -/
theorem kappa_eq (X : SeifertWRTData) : X.κ = (1 + I) * (√(π * X.P) : ℝ) := by
  have hP : (0 : ℝ) < X.P := by
    exact_mod_cast Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.2 fun j _ => by have := X.two_le j; omega)
  have h0 : 0 < √(π * X.P) := Real.sqrt_pos.2 (mul_pos Real.pi_pos hP)
  have h1 : ((√(π * X.P) : ℝ) : ℂ) ^ 2 = π * X.P := by
    rw [← ofReal_pow, Real.sq_sqrt (mul_pos Real.pi_pos hP).le]; push_cast; rfl
  have h2 : (2 * π * I * X.P : ℂ) = ((1 + I) * (√(π * X.P) : ℝ)) ^ 2 := by
    rw [mul_pow, h1]; linear_combination (-(π * X.P : ℂ)) * I_sq
  rw [SeifertWRTData.κ, h2, show (1 / 2 : ℂ) = 2⁻¹ by norm_num]
  exact sq_cpow_two_inv (by simpa using h0)

end QOU.Mass.AndersenMistegard
