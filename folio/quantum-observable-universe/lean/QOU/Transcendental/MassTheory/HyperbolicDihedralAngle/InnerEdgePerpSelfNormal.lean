import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.NormEdgePerp

/-!
# `HyperbolicDihedralAngle`, step 4 of 8: `inner_edgePerp_self_normal`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 inner_edgePerp_self_normal
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **`edgePerp n s` lies in its own face**: it is perpendicular to the face's
base normal `n` (dot product zero) — the "in-face" certificate. -/
theorem inner_edgePerp_self_normal (n : ℝ × ℝ) (s : ℝ) :
    ⟪edgePerp n s, embN n⟫ = 0 := by
  rw [edgePerp, embN, inner2]; ring

end QOU.Archimedean
