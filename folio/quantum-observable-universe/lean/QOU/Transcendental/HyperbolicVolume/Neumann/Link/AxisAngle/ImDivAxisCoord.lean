import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle.AxisCoordNe

/-!
# `im_div_axisCoord`

Archimedean step: T1 im_div_axisCoord
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology

theorem im_div_axisCoord {y : Fin 3 → ℝ} (k : Fin 3) : (axisCoord (Pi.single k 1) / axisCoord y).im = angleForm y k := by
  have h1 : Complex.normSq (axisCoord y) = axisSq y := by
    rw [axisCoord_apply, Complex.normSq_apply]; simp [axisSq]; ring
  rw [Complex.div_im, h1, axisCoord_apply, axisCoord_apply]
  fin_cases k <;> simp [angleForm]; ring

end QOU.HyperbolicVolume.Neumann
