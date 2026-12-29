import Mathlib.Analysis.SpecialFunctions.Integrability.Basic
import Mathlib.MeasureTheory.Integral.Pi
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable.ContinuousAxisSq

/-!
# `inv_axis_le`

`1/ρ ≤ |y₁|^(-1/2) |y₂|^(-1/2)`.

Archimedean step: T1 inv_axis_le
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

/-- `1/ρ ≤ |y₁|^(-1/2) |y₂|^(-1/2)`. -/
theorem inv_axis_le {y : Fin 3 → ℝ} (h1 : y 1 ≠ 0) (h2 : y 2 ≠ 0) :
    (Real.sqrt (axisSq y))⁻¹ ≤ |y 1| ^ (-(1 / 2) : ℝ) * |y 2| ^ (-(1 / 2) : ℝ) := by
  have a1 := abs_pos.2 h1
  have a2 := abs_pos.2 h2
  rw [← Real.mul_rpow a1.le a2.le, Real.rpow_neg (by positivity), ← Real.sqrt_eq_rpow]
  refine inv_anti₀ (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_le_sqrt ?_)
  rw [axisSq, ← sq_abs (y 1), ← sq_abs (y 2)]
  nlinarith [sq_nonneg (|y 1| - |y 2|)]

end QOU.HyperbolicVolume.Neumann
