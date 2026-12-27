import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle.AxisCoordApply

/-!
# `norm_axisCoord`

Archimedean step: T1 norm_axisCoord
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology

theorem norm_axisCoord (y : Fin 3 → ℝ) : ‖axisCoord y‖ = √(axisSq y) := by
  rw [axisCoord_apply, Complex.norm_def, Complex.normSq_apply]
  congr 1; simp [axisSq]; ring

end QOU.HyperbolicVolume.Neumann
