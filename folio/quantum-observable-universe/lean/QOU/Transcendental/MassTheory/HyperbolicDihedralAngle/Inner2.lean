import QOU.Transcendental.MassTheory.GeodesicFaceH3
import QOU.Transcendental.MassTheory.GeodesicFaceH3.NormHemisphereNormal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `HyperbolicDihedralAngle`, step 1 of 8: `inner2`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 inner2
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-! ### 2D inner-product helpers -/

/-- An explicit horizontal Euclidean 2-vector. -/
noncomputable def v2 (a b : ℝ) : EuclideanSpace ℝ (Fin 2) := !₂[a, b]

/-- Embed a base direction `n : ℝ²` as a horizontal Euclidean 2-vector. -/
noncomputable def embN (n : ℝ × ℝ) : EuclideanSpace ℝ (Fin 2) := v2 n.1 n.2

/-- The inner product of two explicit horizontal 2-vectors is the dot product. -/
theorem inner2 (a b c d : ℝ) : ⟪v2 a b, v2 c d⟫ = a * c + b * d := by
  simp [v2, EuclideanSpace.inner_eq_star_dotProduct, dotProduct, Fin.sum_univ_two]; ring

end QOU.Archimedean
