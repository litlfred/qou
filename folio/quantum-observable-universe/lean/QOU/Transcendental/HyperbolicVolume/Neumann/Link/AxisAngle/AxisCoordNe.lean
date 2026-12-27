import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle.NormAxisCoord

/-!
# `axisCoord_ne`

Archimedean step: T1 axisCoord_ne
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology

theorem axisCoord_ne {y : Fin 3 → ℝ} (h : axisSq y ≠ 0) : axisCoord y ≠ 0 :=
  norm_pos_iff.1 (by rw [norm_axisCoord]; exact Real.sqrt_pos.2 ((axisSq_nonneg y).lt_of_ne' h))

end QOU.HyperbolicVolume.Neumann
