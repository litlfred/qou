/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.WronskianConst

set_option autoImplicit false

/-!
# The value at a turning point: `osc_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

/-- the solution in the direction of the oscillations -/
def osc (x : ℝ) : ℂ := sol (-x)

/-- its derivative -/
def osc' (x : ℝ) : ℂ := -solDeriv (-x)

theorem osc_deriv (x : ℝ) : HasDerivAt osc (osc' x) x := by
  have h := (hasDerivAt_sol (-x)).scomp x (hasDerivAt_neg x)
  simp only [Function.comp_def, neg_one_smul] at h
  exact h

end

end QOU.TaylorWoodward.TurningPoint
