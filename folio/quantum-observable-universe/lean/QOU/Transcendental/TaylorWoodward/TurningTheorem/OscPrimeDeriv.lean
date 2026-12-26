/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.OscDeriv

set_option autoImplicit false

/-!
# The value at a turning point: `osc'_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem osc'_deriv (x : ℝ) : HasDerivAt osc' (-x * osc x) x := by
  show HasDerivAt (fun i => -solDeriv (-i)) (-x * osc x) x
  simpa [osc, Function.comp_def, Pi.neg_def] using ((hasDerivAt_solDeriv (-x)).scomp x (hasDerivAt_neg x)).neg

end

end QOU.TaylorWoodward.TurningPoint
