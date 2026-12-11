import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.InnerEdgePerp

/-!
# `HyperbolicDihedralAngle`, step 6 of 8: `inner_edgePerp_normal`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 inner_edgePerp_normal
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **The dot product of an `edgePerp` vector with a neighbour's base normal** —
the quantity whose SIGN certifies the interior orientation (negative = points
into the neighbour's half-space, i.e. into the wedge). -/
theorem inner_edgePerp_normal (n₁ n₂ : ℝ × ℝ) (s₁ : ℝ) :
    ⟪edgePerp n₁ s₁, embN n₂⟫ = s₁ * (n₁.1 * n₂.2 - n₁.2 * n₂.1) := by
  rw [edgePerp, embN, inner2]; ring

/-! ### The dihedral angle -/

end QOU.Archimedean
