import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian
import QOU.Core.PerLoopPlaneReebClass

/-!
# `PerLoopPlaneReeb`, step 1 of 7: `anisoMass_eq`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 anisoMass_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- Anisotropic Gaussian mass: `∫ exp(−x²/(4w₁t)) exp(−y²/(4w₂t))`. -/
noncomputable def anisoMass (w₁ w₂ t : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ, Real.exp (-(1 / (4 * w₁ * t)) * p.1 ^ 2) *
    Real.exp (-(1 / (4 * w₂ * t)) * p.2 ^ 2)

/-- **`M = 4πt√(w₁w₂)`.** -/
theorem anisoMass_eq {w₁ w₂ t : ℝ} (h₁ : 0 < w₁) (h₂ : 0 < w₂) (ht : 0 < t) :
    anisoMass w₁ w₂ t = 4 * π * t * Real.sqrt (w₁ * w₂) := by
  unfold anisoMass
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => Real.exp (-(1 / (4 * w₁ * t)) * x ^ 2))
    (fun y : ℝ => Real.exp (-(1 / (4 * w₂ * t)) * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian, integral_gaussian,
    ← Real.sqrt_mul (by positivity)]
  have e : π / (1 / (4 * w₁ * t)) * (π / (1 / (4 * w₂ * t))) =
      (4 * π * t) ^ 2 * (w₁ * w₂) := by
    field_simp
  rw [e, Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]

end PerLoopPlane
end QOU.Archimedean
