import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CylinderIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue.AeAxisSqNe

/-!
# `axisScale_apply`

Archimedean step: T1 axisScale_apply
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicManifoldVolume

/-- The scaling of the two coordinates transverse to the axis. -/
noncomputable def axisScale (ε : ℝ) : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0, ε • ContinuousLinearMap.proj 1, ε • ContinuousLinearMap.proj 2]

theorem axisScale_apply (ε : ℝ) (y : Fin 3 → ℝ) : axisScale ε y = ![y 0, ε * y 1, ε * y 2] := by
  funext i; fin_cases i <;> rfl

end QOU.HyperbolicVolume.Neumann
