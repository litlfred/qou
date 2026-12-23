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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiAnalyticAtZero
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDifferentiableAt
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.SinhDiagEqZero

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_diag_continuous`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- `Φ` is continuous along the diagonal. -/
theorem Phi_diag_continuous (hn : 3 ≤ n) (p : Fin n → ℕ) : Continuous fun x : ℝ => Phi p ((1 + I) * x) := by
  rw [continuous_iff_continuousAt]; intro x
  refine ContinuousAt.comp (g := Phi p) (f := fun x : ℝ => (1 + I) * (x : ℂ)) ?_ (by fun_prop)
  by_cases h : sinh ((1 + I) * x) = 0
  · obtain ⟨m, e1, e2⟩ := sinh_diag_eq_zero h
    have hm : (m : ℝ) = 0 := by
      rw [ofReal_im] at e2
      exact (mul_eq_zero.1 (by linarith : (m : ℝ) * π = 0)).resolve_right Real.pi_ne_zero
    show ContinuousAt (Phi p) ((1 + I) * x)
    rw [e1, show (m : ℂ) = 0 by exact_mod_cast hm, zero_mul, zero_mul]
    exact (Phi_analyticAt_zero hn p).1.continuousAt
  · exact (Phi_differentiableAt p h).continuousAt

end QOU.Mass.AndersenMistegard
