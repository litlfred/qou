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

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_differentiableAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- `Φ` is differentiable off the zeros of `sinh`. -/
theorem Phi_differentiableAt (p : Fin n → ℕ) {w : ℂ} (h : sinh w ≠ 0) : DifferentiableAt ℂ (Phi p) w := by
  unfold Phi
  refine ((differentiableAt_const _).mul (DifferentiableAt.fun_finset_prod fun j _ => ?_)).mul
    ((differentiableAt_sinh.pow _).inv (pow_ne_zero _ h))
  exact (differentiableAt_id.div_const _).csinh

end QOU.Mass.AndersenMistegard
