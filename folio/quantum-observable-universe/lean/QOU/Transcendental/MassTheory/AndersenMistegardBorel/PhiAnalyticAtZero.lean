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
import QOU.Transcendental.MathlibExt.LineResidue.DslopeSinhAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.DslopeSinhZero
import QOU.Transcendental.MathlibExt.LineResidue.SinhEqMulDslope

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_analyticAt_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- near `0` the function is analytic, with value `0` -/
theorem Phi_analyticAt_zero (hn : 3 ≤ n) (p : Fin n → ℕ) : AnalyticAt ℂ (Phi p) 0 ∧ Phi p 0 = 0 := by
  have h0 : Phi p 0 = 0 := by
    have : Phi p 0 = 1 / 4 * (∏ j, sinh (0 / p j)) * (sinh 0 ^ (n - 2))⁻¹ := rfl
    rw [this, sinh_zero, zero_pow (by omega)]; simp
  refine ⟨?_, h0⟩
  have e : Phi p = fun w => 1 / 4 * w ^ 2 * (∏ j, ((p j : ℂ)⁻¹ * dslope sinh 0 (w / p j))) * (dslope sinh 0 w ^ (n - 2))⁻¹ := by
    funext w
    rcases eq_or_ne w 0 with rfl | hw
    · rw [h0]; simp
    have h1 : ∏ j, sinh (w / p j) = w ^ n * ∏ j, ((p j : ℂ)⁻¹ * dslope sinh 0 (w / p j)) := by
      conv_lhs => enter [2, j]; rw [sinh_eq_mul_dslope, div_eq_mul_inv, mul_assoc]
      rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
      simp only [div_eq_mul_inv]
    obtain ⟨d, rfl⟩ : ∃ d, n = d + 2 := ⟨n - 2, by omega⟩
    rw [Phi, h1, sinh_eq_mul_dslope w, mul_pow, mul_inv, Nat.add_sub_cancel, pow_add w d 2]
    have : w ^ d ≠ 0 := pow_ne_zero _ hw
    field_simp
  rw [e]
  refine ((by fun_prop : AnalyticAt ℂ (fun w : ℂ => 1 / 4 * w ^ 2) 0).mul
    (Finset.analyticAt_fun_prod _ fun j _ => analyticAt_const.mul ?_)).mul ((dslope_sinh_analyticAt.pow _).inv ?_)
  · exact AnalyticAt.comp (f := fun w : ℂ => w / p j) (by convert dslope_sinh_analyticAt using 1 <;> simp [dslope, (Complex.hasDerivAt_sinh 0).deriv])
      (by simp only [div_eq_mul_inv]; fun_prop)
  · rw [Pi.pow_apply, dslope_sinh_zero]; simp

end QOU.Mass.AndersenMistegard
