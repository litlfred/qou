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

/-!
# Residues along horizontal lines

Archimedean step: T3 `sinh_diag_eq_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- the points `w = iπm` in the coordinate `z = w/(1+i)` -/
theorem sinh_diag_eq_zero {z : ℂ} (h : sinh ((1 + I) * z) = 0) : ∃ m : ℤ, (1 + I) * z = m * π * I ∧ z.im = m * π / 2 := by
  have h1 : sin ((1 + I) * z * I) = 0 := by rw [sin_mul_I, h, zero_mul]
  obtain ⟨m, hm⟩ := sin_eq_zero_iff.1 h1
  have h2 : (1 + I) * z = -m * π * I := by linear_combination (-I) * hm + (1 + I) * z * I_sq
  refine ⟨-m, by push_cast; exact h2, ?_⟩
  have h3 := congrArg im h2
  have h4 := congrArg re h2
  simp at h3 h4
  push_cast; linarith

end Complex.LineResidue
