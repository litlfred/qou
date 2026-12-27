import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit.PolarAxis

/-!
# `radial_turnField`

The radial component of the field.

Archimedean step: T1 radial_turnField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The radial component of the field. -/
theorem radial_turnField (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (u : Circle) (x : ℝ) {r : ℝ} (hr : 0 < r) (θ : ℝ) {y : Fin 3 → ℝ}
    (hy : y = ![x, r * Real.cos θ, r * Real.sin θ]) :
    (r : ℂ) * (turnField ψ k b g (angleForm y) u y 1 * Real.cos θ + turnField ψ k b g (angleForm y) u y 2 * Real.sin θ) =
      r * (turnRest ψ k b g u 2 0 y * Real.cos θ + turnRest ψ k b g u 0 1 y * Real.sin θ) - turnPart ψ k b g u 0 y := by
  have h0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have h1 : angleForm y 0 = 0 := rfl
  have h2 : angleForm y 1 = -(Real.sin θ / r) := by
    show -y 2 / axisSq y = _
    rw [hy, (polar_axis x hr θ).1]; show -(r * Real.sin θ) / r ^ 2 = _
    rw [neg_div, pow_two, mul_div_mul_left _ _ hr.ne']
  have h3 : angleForm y 2 = Real.cos θ / r := by
    show y 1 / axisSq y = _
    rw [hy, (polar_axis x hr θ).1]; show (r * Real.cos θ) / r ^ 2 = _
    rw [pow_two, mul_div_mul_left _ _ hr.ne']
  have h4 : (Real.cos θ : ℂ) ^ 2 + (Real.sin θ : ℂ) ^ 2 = 1 := by exact_mod_cast Real.cos_sq_add_sin_sq θ
  have h5 : (r : ℂ) * (r : ℂ)⁻¹ = 1 := mul_inv_cancel₀ h0
  show (r : ℂ) * (turnCoeff ψ k b g (angleForm y) u 2 0 y * _ + turnCoeff ψ k b g (angleForm y) u 0 1 y * _) = _
  simp only [turnCoeff, h1, h2, h3]
  push_cast at h4 ⊢
  simp only [div_eq_mul_inv]
  linear_combination (-(turnPart ψ k b g u 0 y) * (Complex.cos θ ^ 2 + Complex.sin θ ^ 2)) * h5 - turnPart ψ k b g u 0 y * h4

end QOU.HyperbolicVolume.Neumann
