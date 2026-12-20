import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.MemHemisphereE

/-!
# `TotallyGeodesicFaces`, step 6 of 7: `dist_zero_sq`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 dist_zero_sq
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-- `dist p 0 = ‖p‖`, and `‖p‖² = ∑ (p i)²` on the Euclidean carrier — the bridge
between the inversion's `dist`-language and the corpus sphere equation. -/
theorem dist_zero_sq (p : E) :
    (dist p (0 : E)) ^ 2 = (p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 := by
  rw [dist_zero_right, ← real_inner_self_eq_norm_sq]
  simp only [PiLp.inner_apply, RCLike.inner_apply, starRingEnd_apply, star_trivial,
    Fin.sum_univ_three]
  ring

end QOU.Archimedean
