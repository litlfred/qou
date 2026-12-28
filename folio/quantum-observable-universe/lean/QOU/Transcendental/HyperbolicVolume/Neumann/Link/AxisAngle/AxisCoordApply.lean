import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `axisCoord_apply`

Archimedean step: T1 axisCoord_apply
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology

/-- The derivative of the angle around the first axis. -/
noncomputable def angleForm (y : Fin 3 → ℝ) : Fin 3 → ℝ := ![0, -y 2 / axisSq y, y 1 / axisSq y]

/-- The transverse coordinate. -/
noncomputable def axisCoord : (Fin 3 → ℝ) →L[ℝ] ℂ :=
  Complex.ofRealCLM.comp (ContinuousLinearMap.proj 1) + Complex.I • Complex.ofRealCLM.comp (ContinuousLinearMap.proj 2)

theorem axisCoord_apply (y : Fin 3 → ℝ) : axisCoord y = y 1 + Complex.I * y 2 := rfl

end QOU.HyperbolicVolume.Neumann
