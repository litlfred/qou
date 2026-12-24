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

Archimedean step: T3 `one_sub_exp_diag_eq_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- The zeros of `1 - e^{-2kw}` in the coordinate `z = w/(1+i)`. -/
theorem one_sub_exp_diag_eq_zero {k : ℕ} (hk : 0 < k) {z : ℂ} (h : 1 - exp (-2 * k * ((1 + I) * z)) = 0) :
    ∃ m : ℤ, (1 + I) * z = m * π * I / k ∧ z.im = m * π / (2 * k) := by
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hk1 : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  obtain ⟨m, hm⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h).symm
  have h2 : k * ((1 + I) * z) = ((-m : ℤ) : ℂ) * π * I := by push_cast; linear_combination (-1/2) * hm
  refine ⟨-m, by rw [← h2]; field_simp, ?_⟩
  have h2' : (1 + I) * z = (((-m : ℤ) * π / k : ℝ) : ℂ) * I := by
    push_cast at h2 ⊢; field_simp; linear_combination h2
  have h3 := congrArg im h2'
  have h4 := congrArg re h2'
  rw [mul_I_re, ofReal_im, neg_zero] at h4
  rw [mul_I_im, ofReal_re] at h3
  simp only [mul_im, mul_re, add_re, add_im, one_re, one_im, I_re, I_im] at h3 h4
  have h5 : z.re = z.im := by linarith
  rw [h5] at h3
  field_simp at h3 ⊢; linarith

end Complex.LineResidue
