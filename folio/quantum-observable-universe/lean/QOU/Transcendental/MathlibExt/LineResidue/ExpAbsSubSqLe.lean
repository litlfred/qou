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

Archimedean step: T3 `exp_abs_sub_sq_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- a Gaussian beats any exponential -/
theorem exp_abs_sub_sq_le {A B : ℝ} (hB : 0 < B) {x : ℝ} (hx : x ≠ 0) :
    Real.exp (A * |x| - B * x ^ 2) ≤ 2 * Real.exp ((A + 1) ^ 2 / (4 * B)) / x ^ 2 := by
  rw [le_div_iff₀ (by positivity)]
  have h1 : x ^ 2 ≤ 2 * Real.exp |x| := by
    have := Real.quadratic_le_exp_of_nonneg (abs_nonneg x)
    rw [sq_abs] at this; linarith [abs_nonneg x]
  calc _ ≤ Real.exp (A * |x| - B * x ^ 2) * (2 * Real.exp |x|) := by gcongr
    _ = 2 * Real.exp ((A + 1) * |x| - B * x ^ 2) := by rw [mul_left_comm, ← Real.exp_add]; ring_nf
    _ ≤ _ := by
      gcongr
      rw [le_div_iff₀ (by positivity), ← sq_abs x]
      nlinarith [sq_nonneg (A + 1 - 2 * B * |x|)]

end Complex.LineResidue
