/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Residues along horizontal lines

Archimedean step: T3 `bernoulliFactor_analyticAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `e^{αx} x/(1 - e^{-2x})` is analytic at `0`. -/
theorem bernoulliFactor_analyticAt (α : ℂ) : AnalyticAt ℂ (bernoulliFactor α) 0 := by
  have h : AnalyticAt ℂ (fun x : ℂ => 1 - exp (-2 * x)) 0 := by fun_prop
  obtain ⟨q, hq⟩ := h
  have hd : HasDerivAt (fun x : ℂ => 1 - exp (-2 * x)) 2 0 := by
    have := (((hasDerivAt_id (0:ℂ)).const_mul (-2)).cexp).const_sub 1
    simpa using this
  refine (by fun_prop : AnalyticAt ℂ (fun x => exp (α * x)) 0).mul
    (hq.has_fpower_series_dslope_fslope.analyticAt.inv ?_)
  rw [dslope_same, hd.deriv]; norm_num

end Complex.LineResidue
