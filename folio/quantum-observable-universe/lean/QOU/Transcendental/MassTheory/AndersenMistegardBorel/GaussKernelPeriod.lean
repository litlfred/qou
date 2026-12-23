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

Archimedean step: T3 `gaussKernel_period`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- Under the shift by `2πiP` the kernel is multiplied by `e^{-2kw}`. -/
theorem gaussKernel_period {P : ℕ} (hP : P ≠ 0) (k : ℕ) (w : ℂ) :
    gaussKernel P k (w + 2 * π * I * P) = gaussKernel P k w * exp (-2 * k * w) := by
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  have := exp_neg_two_pi_I_int (k * P)
  rw [gaussKernel, gaussKernel, ← exp_add, ← mul_one (exp (I * k * w ^ 2 / _ + _)), ← this, ← exp_add]
  congr 1
  push_cast
  field_simp
  linear_combination (4 * k * π * P * w + 4 * k * π ^ 2 * P ^ 2 * I) * I_sq

end QOU.Mass.AndersenMistegard
