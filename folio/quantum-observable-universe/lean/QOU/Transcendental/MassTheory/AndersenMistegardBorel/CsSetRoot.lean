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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExpNegTwoPiIInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `csSet_root`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- The phases `e^{2πiθ}` are roots of unity of order dividing `4P`. -/
theorem csSet_root (p : Fin n → ℕ) (hP : ∏ j, p j ≠ 0) : ∀ θ ∈ csSet p, exp (2 * π * I * θ) ^ (4 * ∏ j, p j) = 1 := by
  intro θ hθ
  obtain ⟨m, -, rfl⟩ := Finset.mem_image.1 hθ
  have hP' : ((∏ j, p j : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  rw [← exp_nat_mul, csRep, Nat.cast_mul]
  generalize ((∏ j, p j : ℕ) : ℂ) = P at hP' ⊢
  rw [show ((4 : ℕ) : ℂ) * P * (2 * π * I * (-((m ^ 2 % (4 * (∏ j, p j : ℕ)) : ℤ) : ℂ) / (4 * P)))
    = -(2 * π * I * ((m ^ 2 % (4 * (∏ j, p j : ℕ)) : ℤ) : ℂ)) by push_cast; field_simp]
  exact exp_neg_two_pi_I_int _

end QOU.Mass.AndersenMistegard
