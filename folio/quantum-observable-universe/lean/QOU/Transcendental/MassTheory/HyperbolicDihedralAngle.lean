import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.DihedralAngleEqEuclidean

/-
# File 3 — the hyperbolic dihedral angle along a vertical edge.

The dihedral angle of a wedge along a common edge is the hyperbolic angle
between two tangent vectors, one in each face, each perpendicular to the edge and
pointing into its face (into the wedge).  By File 1 (conformality) this equals
the Euclidean angle between those tangent vectors, at any height.

This file handles the case both of whose faces are **vertical planes** — the
∞-edges of the ideal tetrahedron, where the common edge is a vertical geodesic
ray to `∞`.  There the edge is vertical, so the edge-perpendicular in-face
tangent vectors are **horizontal**: for a vertical plane with base normal `n`, the
in-face horizontal direction is the 90°-rotation `(−n.2, n.1)` of `n` (times an
orientation sign `s = ±1` chosen to point into the wedge).

`dihedralAngle z e₁ e₂` is literally the hyperbolic angle `hypAngle z e₁ e₂`
between the two edge-perpendicular in-face tangent vectors — the DEFINITION of a
dihedral angle.  Its geometric content is entirely in *which* vectors `e₁, e₂`
are the correct edge-perpendicular in-face vectors of a given pair of faces; that
is certified by `norm_edgePerp` (unit), `inner_edgePerp_self_normal`
(perpendicular to its own face's normal ⇒ lies IN the face), and — where a
concrete wedge is analysed (File 4) — `inner_edgePerp_normal` (the interior
orientation).

The workhorse `dihedralAngle_edgePerp` reads the dihedral value off the dot
product of the two (unit) edge-perpendicular vectors: if it is `cos θ` with
`θ ∈ [0, π]`, the dihedral angle is `θ`.  File 4 supplies the dot product for the
three ∞-edges of the chimney and gets `(α, β, γ)`.

Archimedean (ℝ): `arccos`, `cos`, ordering — §7c.

-- Ref: [thurston1978] Ch. 7 (dihedral angles of ideal polyhedra; the conformal
--   model measures them as Euclidean angles between face tangents)
-- Ref: [milnor1982] Appendix
-- Ref: [leitner2026] beans qou-473l (T2 File 3), qou-idvt (T2)

The earlier steps of this file are a chain of modules under `HyperbolicDihedralAngle/`, one
archimedean step each (issue #12834).

Archimedean step: T3 dihedralAngle_edgePerp
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **The workhorse.**  If the two interior edge-perpendicular in-face vectors are
unit (base normals unit, signs `±1`) and their dot product is `cos θ` for some
`θ ∈ [0, π]`, then the dihedral angle along that edge is `θ`.

This is genuinely non-vacuous: the dot product is the actual Euclidean dot of the
two rotated normals, and `θ` is recovered as `arccos` of it — the standard
measurement of a dihedral angle in the conformal model. -/
theorem dihedralAngle_edgePerp {z : ℝ} (hz : 0 < z) {n₁ n₂ : ℝ × ℝ} {s₁ s₂ θ : ℝ}
    (hn1 : n₁.1 ^ 2 + n₁.2 ^ 2 = 1) (hn2 : n₂.1 ^ 2 + n₂.2 ^ 2 = 1)
    (hs1 : s₁ ^ 2 = 1) (hs2 : s₂ ^ 2 = 1)
    (hdot : s₁ * s₂ * (n₁.1 * n₂.1 + n₁.2 * n₂.2) = Real.cos θ)
    (hθ0 : 0 ≤ θ) (hθπ : θ ≤ Real.pi) :
    dihedralAngle z (edgePerp n₁ s₁) (edgePerp n₂ s₂) = θ := by
  rw [dihedralAngle, hypAngle_eq_angle hz, InnerProductGeometry.angle,
    inner_edgePerp, norm_edgePerp hn1 hs1, norm_edgePerp hn2 hs2, hdot, mul_one,
    div_one]
  exact Real.arccos_cos hθ0 hθπ

end QOU.Archimedean
