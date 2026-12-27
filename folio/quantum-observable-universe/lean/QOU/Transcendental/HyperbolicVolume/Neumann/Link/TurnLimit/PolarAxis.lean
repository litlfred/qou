import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.ContinuousHalfCircle

/-!
# `polar_axis`

Polar coordinates around the axis.

Archimedean step: T1 polar_axis
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- Polar coordinates around the axis. -/
theorem polar_axis (x : ℝ) {r : ℝ} (hr : 0 < r) (θ : ℝ) : axisSq ![x, r * Real.cos θ, r * Real.sin θ] = r ^ 2 ∧
    (halfCircle θ : ℂ) ^ 2 * ‖axisCoord ![x, r * Real.cos θ, r * Real.sin θ]‖ = axisCoord ![x, r * Real.cos θ, r * Real.sin θ] := by
  have h1 : axisSq ![x, r * Real.cos θ, r * Real.sin θ] = r ^ 2 := by
    show (r * Real.cos θ) ^ 2 + (r * Real.sin θ) ^ 2 = r ^ 2
    linear_combination r ^ 2 * Real.cos_sq_add_sin_sq θ
  refine ⟨h1, ?_⟩
  rw [norm_axisCoord, h1, Real.sqrt_sq hr.le, coe_halfCircle, halfTurn, ← Complex.exp_nat_mul, axisCoord_apply]
  show _ = ((r * Real.cos θ : ℝ) : ℂ) + Complex.I * ((r * Real.sin θ : ℝ) : ℂ)
  rw [show ((2 : ℕ) : ℂ) * (((θ / 2 : ℝ) : ℂ) * Complex.I) = θ * Complex.I by push_cast; ring, Complex.exp_mul_I]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann
