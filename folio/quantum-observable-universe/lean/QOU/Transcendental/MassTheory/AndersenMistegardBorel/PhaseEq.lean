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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExpNegTwoPiIInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `phase_eq`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- the phase of the residue at `iπm` -/
theorem phase_eq {P : ℕ} (hP : P ≠ 0) (k : ℕ) (m : ℤ) :
    exp (-(π * I * k * m ^ 2 / (2 * P))) = exp (2 * π * I * k * csRep P m) := by
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  have h1 : (m : ℂ) ^ 2 = ((m ^ 2 % (4 * P) : ℤ) : ℂ) + 4 * P * ((m ^ 2 / (4 * P) : ℤ) : ℂ) := by
    have := congrArg (Int.cast : ℤ → ℂ) (Int.emod_add_mul_ediv (m ^ 2) (4 * (P : ℤ)))
    rw [Int.cast_add, Int.cast_mul, Int.cast_mul, Int.cast_pow] at this
    exact_mod_cast this.symm
  rw [show -(π * I * k * m ^ 2 / (2 * P) : ℂ) = -(2 * π * I * ((k * (m ^ 2 / (4 * P)) : ℤ) : ℂ)) + 2 * π * I * k * csRep P m by
    rw [h1, csRep]; push_cast; field_simp; ring, exp_add, exp_neg_two_pi_I_int, one_mul]

end QOU.Mass.AndersenMistegard
