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
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Residues along horizontal lines

Archimedean step: T3 `one_le_norm_sinh`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `|sinh w| ≥ 1` when `|Re w| ≥ 1`. -/
theorem one_le_norm_sinh {w : ℂ} (h : 1 ≤ |w.re|) : 1 ≤ ‖sinh w‖ := by
  have h1 : |Real.sinh w.re| ≤ ‖sinh w‖ := by
    rw [sinh, norm_div, norm_ofNat, Real.sinh_eq, abs_div, abs_two]
    gcongr
    simpa [norm_exp] using abs_norm_sub_norm_le (exp w) (exp (-w))
  refine le_trans ?_ h1
  rw [Real.abs_sinh]
  exact h.trans (Real.self_le_sinh_iff.2 (abs_nonneg _))

end Complex.LineResidue
