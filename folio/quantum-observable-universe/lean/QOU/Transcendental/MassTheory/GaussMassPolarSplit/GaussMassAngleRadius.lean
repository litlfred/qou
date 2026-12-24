import QOU.Transcendental.MassTheory.GaussMassPolarSplit.GaussMassPolar

/-!
# `GaussMassPolarSplit`, step 3 of 6: `gaussMass_angle_radius`

Split from `QOU.Transcendental.MassTheory.GaussMassPolarSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassPolarSplit.lean`.

Archimedean step: T3 gaussMass_angle_radius
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- **Angle × radius.** `M(t) = (length of the angle range) · (radial integral)`. -/
theorem gaussMass_angle_radius (t : ℝ) : gaussMass t = radialMass t * angleLength := by
  rw [gaussMass_polar, polarCoord_target]
  have := setIntegral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun r : ℝ => r * Real.exp (-(r ^ 2) / (4 * t))) (fun _ : ℝ => (1 : ℝ))
    (Ioi (0 : ℝ)) (Ioo (-π) π)
  simp only [mul_one] at this
  rw [Measure.volume_eq_prod, this]
  rfl

end GaussMassPolarSplit
end QOU.Archimedean
