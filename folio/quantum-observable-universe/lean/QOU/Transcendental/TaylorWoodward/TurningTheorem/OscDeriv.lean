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
  simpa [osc, osc', Function.comp_def] using (hasDerivAt_sol (-x)).scomp x (hasDerivAt_neg x)

end

end QOU.TaylorWoodward.TurningPoint
