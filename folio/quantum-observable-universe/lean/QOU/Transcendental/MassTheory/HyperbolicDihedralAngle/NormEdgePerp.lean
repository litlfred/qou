import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.Norm2One

/-!
# `HyperbolicDihedralAngle`, step 3 of 8: `norm_edgePerp`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T1 norm_edgePerp
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **The interior edge-perpendicular in-face tangent vector** of a vertical face
with base normal `n`, oriented by `s = ±1`.  It is the 90°-rotation
`s·(−n.2, n.1)` of the normal: horizontal (so ⊥ the vertical edge), in the face
plane (⊥ `n`, see `inner_edgePerp_self_normal`), and unit when `n` is unit and
`s = ±1`.  The sign `s` is chosen (per wedge) so the vector points into the
wedge, certified for a concrete wedge by `inner_edgePerp_normal`. -/
noncomputable def edgePerp (n : ℝ × ℝ) (s : ℝ) : EuclideanSpace ℝ (Fin 2) :=
  v2 (s * (-n.2)) (s * n.1)

/-- **`edgePerp` is a unit vector** when the base normal is unit and `s = ±1`. -/
theorem norm_edgePerp {n : ℝ × ℝ} {s : ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1)
    (hs : s ^ 2 = 1) : ‖edgePerp n s‖ = 1 := by
  rw [edgePerp]
  apply norm2_one
  nlinarith [hn, hs]

end QOU.Archimedean
