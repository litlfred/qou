/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspChimney

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# QOU.Core.CuspFrame — putting a vertex at `∞`, and the face that is not met

Two facts used to choose, at a point of a developed tetrahedron, a cusp from which to look at
it.

* **Every boundary point can be put at `∞`** (`exists_linSL_inf`): for a nonzero vector
  `u ∈ ℂ²` there is `g ∈ SL(2, ℂ)` with `g u = (μ, 0)`, `μ ≠ 0`. Explicitly `g = 1` when
  `u₂ = 0`, and otherwise `g = S T(−u₁/u₂)`: the translation takes `u` to `(0, u₂)` and the
  inversion `S` takes that to `(−u₂, 0)`.
* **No point is on all three sides of a triangle** (`exists_edge_pos`): the three edge
  functions `cross (s_b − s_a) (z − s_a)` of a positively oriented triangle add up to twice its
  area, whatever `z` is, so one of them is positive. With the chimney picture
  (`QOU.Core.CuspChimney`), a point of a tetrahedron lies strictly inside the half-space of at
  least one of the three faces through any chosen vertex; that face is a bottom face from
  which the point is seen strictly above.
* **The midpoint of a side is in the triangle** (`mid_mem_tri`): it is a point that two
  triangles sharing that side have in common.

Ring arithmetic.

-- Ref: [ratcliffe] §4.3 (`SL(2, ℂ)` is transitive on the sphere at infinity)
-/

namespace QOU.Core.CuspFrame

open QOU.Core.PlacedTetSides QOU.Core.IdealFaceForm QOU.Core.QuaternionPoincare
open QOU.Core.MobiusDivisionRing
open QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient

/-- **Every boundary point can be put at `∞`.** -/
theorem exists_linSL_inf {u : ℂ × ℂ} (hu : u ≠ 0) :
    ∃ g : SL2C, ∃ μ : ℂ, μ ≠ 0 ∧ linSL g u = (μ, 0) := by
  obtain ⟨u1, u2⟩ := u
  by_cases h2 : u2 = 0
  · subst h2
    have h1 : u1 ≠ 0 := fun h => hu (by simp [h])
    exact ⟨1, u1, h1, by simp [linSL, lin]⟩
  · refine ⟨⟨matS, det_matS⟩ * ⟨translation (-(u1 * u2⁻¹)), det_translation _⟩, -u2,
      neg_ne_zero.mpr h2, ?_⟩
    rw [QOU.Core.EdgeCycleDevelop.linSL_mul]
    simp [linSL, lin, matS, translation, h2]

set_option maxRecDepth 100000 in
/-- **No point is on all three sides of a positively oriented triangle.** -/
theorem exists_edge_pos (s : Fin 4 → ℂ) (m : Fin 4)
    (hor : 0 < cross (s (linkCorners m).2.1 - s (linkCorners m).1)
      (s (linkCorners m).2.2 - s (linkCorners m).1)) (z : ℂ) :
    ∃ k, k ≠ m ∧
      0 < cross (s (linkEdge m k).2 - s (linkEdge m k).1) (z - s (linkEdge m k).1) := by
  obtain ⟨e3, e1, e2⟩ := linkEdge_corners m
  obtain ⟨n1, n2, n3⟩ := linkCorners_ne m
  set a := s (linkCorners m).1
  set b := s (linkCorners m).2.1
  set c := s (linkCorners m).2.2
  have hsum : cross (b - a) (z - a) + cross (c - b) (z - b) + cross (a - c) (z - c) =
      cross (b - a) (c - a) := by
    simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  by_contra hne
  push_neg at hne
  have q3 := hne _ n3
  have q1 := hne _ n1
  have q2 := hne _ n2
  rw [e3] at q3
  rw [e1] at q1
  rw [e2] at q2
  simp only at q1 q2 q3
  linarith

/-- **The midpoint of a side lies in a positively oriented triangle.** -/
theorem mid_mem_tri {a b c z : ℂ} (hor : 0 < cross (b - a) (c - a)) (hz : 2 * z = a + b) :
    z ∈ tri a b c := by
  have hre : z.re = (a.re + b.re) / 2 := by
    have := congrArg Complex.re hz; simp at this; linarith
  have him : z.im = (a.im + b.im) / 2 := by
    have := congrArg Complex.im hz; simp at this; linarith
  have e1 : cross (b - a) (z - a) = 0 := by
    simp only [cross, Complex.sub_re, Complex.sub_im, hre, him]; ring
  have e2 : 2 * cross (c - b) (z - b) = cross (b - a) (c - a) := by
    simp only [cross, Complex.sub_re, Complex.sub_im, hre, him]; ring
  have e3 : 2 * cross (a - c) (z - c) = cross (b - a) (c - a) := by
    simp only [cross, Complex.sub_re, Complex.sub_im, hre, him]; ring
  exact ⟨e1.ge, by linarith, by linarith⟩

end QOU.Core.CuspFrame
