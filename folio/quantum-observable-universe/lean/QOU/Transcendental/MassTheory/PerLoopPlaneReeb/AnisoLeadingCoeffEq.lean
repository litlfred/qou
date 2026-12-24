import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.AnisoMassEq

/-!
# `PerLoopPlaneReeb`, step 2 of 7: `anisoLeadingCoeff_eq`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 anisoLeadingCoeff_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- The anisotropic leading coefficient `t / M`. -/
noncomputable def anisoLeadingCoeff (w₁ w₂ t : ℝ) : ℝ := t / anisoMass w₁ w₂ t

/-- **`a₀ = 1/(4π√(w₁w₂))`.** -/
theorem anisoLeadingCoeff_eq {w₁ w₂ t : ℝ} (h₁ : 0 < w₁) (h₂ : 0 < w₂) (ht : 0 < t) :
    anisoLeadingCoeff w₁ w₂ t = 1 / (4 * π * Real.sqrt (w₁ * w₂)) := by
  unfold anisoLeadingCoeff
  rw [anisoMass_eq h₁ h₂ ht]
  have : 0 < Real.sqrt (w₁ * w₂) := Real.sqrt_pos.mpr (by positivity)
  have : π ≠ 0 := pi_ne_zero
  field_simp

end PerLoopPlane
end QOU.Archimedean
