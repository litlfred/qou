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
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Residues along horizontal lines

Archimedean step: T3 `dslope_sinh_analyticAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `sinh u / u` is analytic at `0`. -/
theorem dslope_sinh_analyticAt : AnalyticAt ℂ (dslope sinh 0) 0 := by
  obtain ⟨q, hq⟩ := (analyticAt_sinh : AnalyticAt ℂ sinh 0)
  exact hq.has_fpower_series_dslope_fslope.analyticAt

end Complex.LineResidue
