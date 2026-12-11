import QOU.Transcendental.MassTheory.GaussMassPolarSplit.GaussMassAngleRadius

/-!
# `GaussMassPolarSplit`, step 4 of 6: `gaussMass_eq_two_pi_mul`

Split from `QOU.Transcendental.MassTheory.GaussMassPolarSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassPolarSplit.lean`.

Archimedean step: T1 gaussMass_eq_two_pi_mul
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- **`M(t) = 2π · radialMass t`.** -/
theorem gaussMass_eq_two_pi_mul (t : ℝ) : gaussMass t = 2 * π * radialMass t := by
  rw [gaussMass_angle_radius, angleLength_eq]; ring

end GaussMassPolarSplit
end QOU.Archimedean
