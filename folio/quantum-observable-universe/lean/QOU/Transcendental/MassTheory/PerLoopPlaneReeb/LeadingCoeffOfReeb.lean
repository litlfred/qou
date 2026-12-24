import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.AnisoMixed

/-!
# `PerLoopPlaneReeb`, step 5 of 7: `leadingCoeff_of_reeb`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 leadingCoeff_of_reeb
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- **Under the Reeb-plane hypothesis, `a₀ = 1/(4π)` (Clause A).** -/
theorem leadingCoeff_of_reeb (wAngle wRadial t : ℝ) [h : PerLoopPlaneReeb wAngle wRadial]
    (ht : 0 < t) : anisoLeadingCoeff wAngle wRadial t = 1 / (4 * π) := by
  rw [h.angle_is_reeb_weight, h.radial_unrescaled,
    anisoLeadingCoeff_eq one_pos one_pos ht]
  simp

end PerLoopPlane
end QOU.Archimedean
