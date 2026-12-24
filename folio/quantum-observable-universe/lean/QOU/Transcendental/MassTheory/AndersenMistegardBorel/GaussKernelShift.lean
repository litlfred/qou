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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExpNegTwoPiIInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `gaussKernel_shift`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- at the points `iπm` the kernel divided by `1 - e^{-2kw}` is a phase times the local factor -/
theorem gaussKernel_shift {P : ℕ} (hP : P ≠ 0) (k : ℕ) (m : ℤ) (u : ℂ) :
    gaussKernel P k (m * π * I + u) * (1 - exp (-2 * k * (m * π * I + u)))⁻¹ =
      exp (-(π * I * k * m ^ 2 / (2 * P))) * localFactor (-(m / P)) (I / (2 * π * P)) k u := by
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have e1 : exp (-2 * k * (m * π * I + u)) = exp (-2 * (k * u)) := by
    have := exp_neg_two_pi_I_int (k * m)
    rw [show -2 * k * (m * π * I + u) = -(2 * π * I * ((k * m : ℤ) : ℂ)) + -2 * (k * u) by push_cast; ring, exp_add, this, one_mul]
  rw [e1, localFactor, gaussKernel, ← mul_assoc, ← mul_assoc, ← exp_add, ← exp_add]
  congr 2
  field_simp
  linear_combination (k * m ^ 2 * π ^ 2 * I + 2 * k * m * π * u) * I_sq

end QOU.Mass.AndersenMistegard
