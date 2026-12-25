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

Archimedean step: T3 `norm_inv_one_sub_exp_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `1/(1 - eˢ)` is bounded away from the imaginary axis. -/
theorem norm_inv_one_sub_exp_le {s : ℂ} (h : 1 ≤ |s.re|) : ‖(1 - exp s)⁻¹‖ ≤ 2 := by
  have h1 : |1 - Real.exp s.re| ≤ ‖1 - exp s‖ := by simpa [norm_exp] using abs_norm_sub_norm_le (1 : ℂ) (exp s)
  have h2 : (1:ℝ) / 2 ≤ |1 - Real.exp s.re| := by
    rcases le_abs'.1 h with h3 | h3
    · have h4 : Real.exp s.re ≤ 1 / 2 := by
        rw [← neg_neg s.re, Real.exp_neg, one_div]
        exact inv_anti₀ two_pos (by linarith [Real.add_one_le_exp (-s.re)])
      rw [abs_of_nonneg (by linarith)]; linarith
    · have := Real.add_one_le_exp s.re
      rw [abs_of_nonpos (by linarith)]; linarith
  rw [norm_inv]
  calc _ ≤ ((1:ℝ) / 2)⁻¹ := inv_anti₀ (by norm_num) (h2.trans h1)
    _ = 2 := by norm_num

end Complex.LineResidue
