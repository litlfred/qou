import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.LeadingCoeffOfReeb

/-!
# `PerLoopPlaneReeb`, step 6 of 7: `eq_flat_of_reeb`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 eq_flat_of_reeb
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- Under the hypothesis the anisotropic coefficient is Clause A's flat coefficient. -/
theorem eq_flat_of_reeb (wAngle wRadial t : ℝ) [PerLoopPlaneReeb wAngle wRadial]
    (ht : 0 < t) : anisoLeadingCoeff wAngle wRadial t = flatLeadingCoeff := by
  rw [leadingCoeff_of_reeb wAngle wRadial t ht, flatLeadingCoeff, leadingCoeff_eq 1 one_pos]

end PerLoopPlane
end QOU.Archimedean
