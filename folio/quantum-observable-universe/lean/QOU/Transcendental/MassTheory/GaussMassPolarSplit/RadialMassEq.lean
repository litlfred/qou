import QOU.Transcendental.MassTheory.GaussMassPolarSplit.GaussMassEqTwoPiMul

/-!
# `GaussMassPolarSplit`, step 5 of 6: `radialMass_eq`

Split from `QOU.Transcendental.MassTheory.GaussMassPolarSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassPolarSplit.lean`.

Archimedean step: T3 radialMass_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassPolarSplit

open Real MeasureTheory Set
open HeatKernelLeadingCoeffGaussian

/-- **The radial factor is `2t`**, derived from `M(t) = 4πt`. -/
theorem radialMass_eq (t : ℝ) (ht : 0 < t) : radialMass t = 2 * t := by
  have h := gaussMass_eq_two_pi_mul t
  rw [gaussMass_eq t ht] at h
  have : (2 * π) ≠ 0 := by positivity
  field_simp at h ⊢
  linarith

end GaussMassPolarSplit
end QOU.Archimedean
