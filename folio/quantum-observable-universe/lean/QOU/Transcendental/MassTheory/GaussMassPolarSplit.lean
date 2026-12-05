import Mathlib.Analysis.SpecialFunctions.PolarCoord
import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian

/-!
# The Gaussian mass splits as angle × radius: `4πt = 2π · 2t`

Bean `qou-l4t2`. Exploration of the conjecture (Carl, 2026-12-04; **not adopted**) that the
`4π` of the leading heat coefficient `a₀ = 1/(4π)` is the photon's `U(1)` orbit volume `2π`
times a heat factor `2t`.

This file proves only the mathematical half: in polar coordinates the Gaussian mass
`M(t) = ∫_{ℝ²} exp(−|z|²/(4t))` factors as

  `M(t) = (∫_{−π}^{π} dθ) · (∫_0^∞ r exp(−r²/(4t)) dr) = 2π · 2t`.

* `gaussMass_polar`: `M(t) = ∫_{(0,∞)×(−π,π)} r exp(−r²/(4t))` (Mathlib's
  `integral_comp_polarCoord_symm`).
* `gaussMass_angle_radius`: the integral factors as (angle length) × (radial integral).
* `angleLength_eq`: the angle factor is `2π`, the Haar length of the circle `ℝ/2πℤ`.
* `radialMass_eq`: the radial factor is `2t`, **derived** from `M(t) = 4πt`
  (`HeatKernelLeadingCoeffGaussian.gaussMass_eq`) by dividing out `2π`.

That the angle circle *is* the photon's `U(1)` gauge orbit is the conjecture; nothing here
asserts it, and nothing links it to `μ₁` (that would need Φ, the owner-gated 08a2 step).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- The radial factor `∫_0^∞ r exp(−r²/(4t)) dr`. -/
noncomputable def radialMass (t : ℝ) : ℝ :=
  ∫ r in Ioi (0 : ℝ), r * Real.exp (-(r ^ 2) / (4 * t))

/-- The angle factor: the length of the angle range `(−π, π)` of polar coordinates. -/
noncomputable def angleLength : ℝ := ∫ _θ in Ioo (-π) π, (1 : ℝ)

/-- **The angle factor is `2π`.** -/
theorem angleLength_eq : angleLength = 2 * π := by
  unfold angleLength
  rw [setIntegral_const, smul_eq_mul, mul_one, Real.volume_real_Ioo_of_le (by linarith [pi_pos])]
  ring

/-- `M(t)` in polar coordinates. -/
theorem gaussMass_polar (t : ℝ) :
    gaussMass t = ∫ p in polarCoord.target, p.1 * Real.exp (-(p.1 ^ 2) / (4 * t)) := by
  unfold gaussMass
  simp_rw [gaussMass_integrand]
  rw [← integral_comp_polarCoord_symm]
  refine setIntegral_congr_fun polarCoord.open_target.measurableSet fun p _ => ?_
  simp only [polarCoord_symm_apply, smul_eq_mul]
  congr 2
  have := Real.cos_sq_add_sin_sq p.2
  linear_combination (-(p.1 ^ 2) / (4 * t)) * this

/-- **Angle × radius.** `M(t) = (length of the angle range) · (radial integral)`. -/
theorem gaussMass_angle_radius (t : ℝ) : gaussMass t = radialMass t * angleLength := by
  rw [gaussMass_polar, polarCoord_target]
  have := setIntegral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun r : ℝ => r * Real.exp (-(r ^ 2) / (4 * t))) (fun _ : ℝ => (1 : ℝ))
    (Ioi (0 : ℝ)) (Ioo (-π) π)
  simp only [mul_one] at this
  rw [Measure.volume_eq_prod, this]
  rfl

/-- **`M(t) = 2π · radialMass t`.** -/
theorem gaussMass_eq_two_pi_mul (t : ℝ) : gaussMass t = 2 * π * radialMass t := by
  rw [gaussMass_angle_radius, angleLength_eq]; ring

/-- **The radial factor is `2t`**, derived from `M(t) = 4πt`. -/
theorem radialMass_eq (t : ℝ) (ht : 0 < t) : radialMass t = 2 * t := by
  have h := gaussMass_eq_two_pi_mul t
  rw [gaussMass_eq t ht] at h
  have : (2 * π) ≠ 0 := by positivity
  field_simp at h ⊢
  linarith

/-- **`4πt = 2π · 2t`** as a factorisation of the Gaussian mass, angle first. -/
theorem gaussMass_split (t : ℝ) (ht : 0 < t) :
    gaussMass t = angleLength * radialMass t ∧ angleLength = 2 * π ∧ radialMass t = 2 * t :=
  ⟨by rw [gaussMass_angle_radius]; ring, angleLength_eq, radialMass_eq t ht⟩

end GaussMassPolarSplit
end QOU.Archimedean
