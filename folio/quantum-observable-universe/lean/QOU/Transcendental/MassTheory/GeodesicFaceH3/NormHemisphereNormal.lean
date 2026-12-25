import QOU.Transcendental.MassTheory.GeodesicFaceH3
import QOU.Transcendental.MassTheory.HyperbolicConformalAngle
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# `GeodesicFaceH3`, step 2 of 2: `norm_hemisphereNormal`

Split from `QOU.Transcendental.MassTheory.GeodesicFaceH3` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_hemisphereNormal
-/


namespace QOU.Archimedean


/-- **The hemisphere normal is a Euclidean unit vector** at a point on the
hemisphere (radius `R > 0`): `‖p / R‖ = ‖p‖ / R = R / R = 1`. -/
theorem norm_hemisphereNormal {R : ℝ} (hR : 0 < R) {p : Fin 3 → ℝ}
    (hp : (p 0) ^ 2 + (p 1) ^ 2 + (p 2) ^ 2 = R ^ 2) :
    ‖hemisphereNormal R p‖ = 1 := by
  have hsum : ‖hemisphereNormal R p‖ ^ 2 = 1 := by
    rw [EuclideanSpace.norm_sq_eq]
    have hR2 : R ^ 2 ≠ 0 := pow_ne_zero 2 (ne_of_gt hR)
    simp only [hemisphereNormal, Fin.sum_univ_three, Real.norm_eq_abs, sq_abs,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two,
      Matrix.tail_cons, div_pow]
    field_simp
    linarith [hp]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 hsum


end QOU.Archimedean
