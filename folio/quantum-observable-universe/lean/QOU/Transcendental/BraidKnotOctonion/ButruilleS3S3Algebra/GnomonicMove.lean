import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.Rep1Vec

/-!
# The left multiplication in the gnomonic chart

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.hasFDerivAt_gnomonic_mul`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

/-- **The left multiplication near the base point.** -/
theorem hasFDerivAt_gnomonic_mul {p : SU 2} (hp : re p ≠ 0) :
    HasFDerivAt (fun u : V3 => gnomonic (p * gnomonic.symm u))
      (LinearMap.toContinuousLinearMap (qDiff (rep1 p))) 0 := by
  have h1 : (fun u : V3 => gnomonic (p * gnomonic.symm u)) = fun u =>
      (re p - dotL (im p) u)⁻¹ •
        ((re p • ContinuousLinearMap.id ℝ V3 + crossL (im p)) u + im p) := by
    funext u
    rw [gnomonic_mul]
    change _ = (re p - dotProduct (im p) u)⁻¹ • (re p • u + crossProduct (im p) u + im p)
    rw [add_right_comm]
  have h0 : re p - dotL (im p) (0 : V3) ≠ 0 := by rwa [map_zero, sub_zero]
  rw [h1]
  have h2 := ((hasDerivAt_inv h0).comp_hasFDerivAt (0 : V3)
    (((dotL (im p)).hasFDerivAt (x := (0 : V3))).const_sub (re p))).smul
    (((re p • ContinuousLinearMap.id ℝ V3 + crossL (im p)).hasFDerivAt (x := (0 : V3))).add_const
      (im p))
  refine h2.congr_fderiv ?_
  ext1 w
  change _ = qDiff (rep1 p) w
  rw [qDiff_apply, rep1_one, rep1_vec]
  simp [crossL_apply, dotL_apply]
  module

end QOU.Eightfold.ButruilleNK.SU2
