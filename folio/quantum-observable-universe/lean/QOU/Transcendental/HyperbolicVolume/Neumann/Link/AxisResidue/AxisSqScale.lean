import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue.AxisScaleApply

/-!
# `axisSq_scale`

Archimedean step: T1 axisSq_scale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicManifoldVolume

theorem axisSq_scale (ε : ℝ) (y : Fin 3 → ℝ) : axisSq (axisScale ε y) = ε ^ 2 * axisSq y := by
  rw [axisScale_apply]; simp [axisSq]; ring

end QOU.HyperbolicVolume.Neumann
