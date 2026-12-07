import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.Inner2

/-!
# `HyperbolicDihedralAngle`, step 2 of 8: `norm2_one`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 norm2_one
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- The norm of an explicit horizontal 2-vector. -/
theorem norm2_one (a b : ℝ) (h : a ^ 2 + b ^ 2 = 1) : ‖v2 a b‖ = 1 := by
  have : ‖v2 a b‖ ^ 2 = 1 := by
    rw [EuclideanSpace.norm_sq_eq]
    simp [v2, Fin.sum_univ_two, Real.norm_eq_abs, sq_abs]; linarith
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this

/-! ### The edge-perpendicular in-face tangent vector -/

end QOU.Archimedean
