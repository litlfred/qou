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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_even`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- `Φ` is even. -/
theorem Phi_even (hn : 2 ≤ n) (p : Fin n → ℕ) (w : ℂ) : Phi p (-w) = Phi p w := by
  obtain ⟨d, rfl⟩ : ∃ d, n = d + 2 := ⟨n - 2, by omega⟩
  unfold Phi
  simp only [neg_div, sinh_neg, Finset.prod_neg, Finset.card_univ, Fintype.card_fin, Nat.add_sub_cancel]
  rw [neg_pow (sinh w) d, mul_inv, pow_add, ← inv_pow]
  have : ((-1 : ℂ) ^ d) * ((-1 : ℂ)⁻¹ ^ d) = 1 := by rw [← mul_pow]; norm_num
  linear_combination (1 / 4 * (∏ j, sinh (w / p j)) * (sinh w ^ d)⁻¹) * this

end QOU.Mass.AndersenMistegard
