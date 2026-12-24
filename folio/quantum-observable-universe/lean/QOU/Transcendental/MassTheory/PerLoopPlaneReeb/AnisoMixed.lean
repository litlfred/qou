import QOU.Transcendental.MassTheory.PerLoopPlaneReeb.AnisoHorizontal

/-!
# `PerLoopPlaneReeb`, step 4 of 7: `aniso_mixed`

Split from `QOU.Transcendental.MassTheory.PerLoopPlaneReeb` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PerLoopPlaneReeb.lean`.

Archimedean step: T3 aniso_mixed
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PerLoopPlane

open Real MeasureTheory HeatKernelLeadingCoeffGaussian

/-- **Mixed plane (corpus weights read literally).** One Reeb axis (weight `1`) and one
horizontal axis (weight `q⁻²`): `a₀ = q/(4π)`. This is what the corpus weights give if the
radial axis is horizontal. It is the alternative to `PerLoopPlaneReeb.radial_unrescaled`. -/
theorem aniso_mixed {q t : ℝ} (hq : 0 < q) (ht : 0 < t) :
    anisoLeadingCoeff 1 (q⁻¹ ^ 2) t = q / (4 * π) := by
  rw [anisoLeadingCoeff_eq one_pos (by positivity) ht, one_mul,
    Real.sqrt_sq (by positivity)]
  have : π ≠ 0 := pi_ne_zero
  field_simp

end PerLoopPlane
end QOU.Archimedean
