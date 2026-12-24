/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Meromorphic.Order

/-!
# The branch squares to `τ`

Archimedean step: T3 `sqrtBranch_mul_self`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- The branch squares to `τ`. -/
theorem sqrtBranch_mul_self (τ : ℂ) : sqrtBranch τ * sqrtBranch τ = τ := by
  unfold sqrtBranch; rw [← sq]; simp

end Complex.Faddeev
