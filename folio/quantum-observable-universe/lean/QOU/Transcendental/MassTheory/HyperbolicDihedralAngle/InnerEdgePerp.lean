import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.InnerEdgePerpSelfNormal

/-!
# `HyperbolicDihedralAngle`, step 5 of 8: `inner_edgePerp`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 inner_edgePerp
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **The dot product of two `edgePerp` vectors.** -/
theorem inner_edgePerp (n₁ n₂ : ℝ × ℝ) (s₁ s₂ : ℝ) :
    ⟪edgePerp n₁ s₁, edgePerp n₂ s₂⟫
      = s₁ * s₂ * (n₁.1 * n₂.1 + n₁.2 * n₂.2) := by
  rw [edgePerp, edgePerp, inner2]; ring

end QOU.Archimedean
