import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.AnisoLeadingCoeffEq

/-!
# `PerLoopPlaneReeb`, step 3 of 7: `aniso_horizontal`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 aniso_horizontal
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- The corpus horizontal q-heat, `w₁ = w₂ = q⁻²`: `a₀ = q²/(4π)`. -/
theorem aniso_horizontal {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    anisoLeadingCoeff (q⁻¹ ^ 2) (q⁻¹ ^ 2) t = q ^ 2 / (4 * π) := by
  rw [anisoLeadingCoeff_eq (by positivity) (by positivity) ht, ← pow_two,
    Real.sqrt_sq (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

end PerLoopPlane
end QOU.Archimedean
