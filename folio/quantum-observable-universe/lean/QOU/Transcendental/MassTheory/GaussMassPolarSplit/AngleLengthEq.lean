import Mathlib.Analysis.SpecialFunctions.PolarCoord
import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian

/-!
# `GaussMassPolarSplit`, step 1 of 6: `angleLength_eq`

Split from `QOU.Transcendental.MassTheory.GaussMassPolarSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassPolarSplit.lean`.

Archimedean step: T1 angleLength_eq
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

end GaussMassPolarSplit
end QOU.Archimedean
