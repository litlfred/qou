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

Archimedean step: T3 `bernoulliFactor_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- Its value at `0` is `1/2`. -/
theorem bernoulliFactor_zero (α : ℂ) : bernoulliFactor α 0 = 1 / 2 := by
  have hd : HasDerivAt (fun x : ℂ => 1 - exp (-2 * x)) 2 0 := by
    have := (((hasDerivAt_id (0:ℂ)).const_mul (-2)).cexp).const_sub 1
    simpa using this
  rw [bernoulliFactor, dslope_same, hd.deriv]; simp

end Complex.LineResidue
