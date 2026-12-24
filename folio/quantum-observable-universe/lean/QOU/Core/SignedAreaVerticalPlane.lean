import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Set.Disjoint
import Mathlib.Order.Basic
import Mathlib.Tactic.Ring

/-!
# Signed area and vertical planes over a commutative ring

`sarea u v w` is twice the signed area of the triangle `(u, v, w)` in the plane `R × R`, the
2-D cross product of `v − u` and `w − u`. It is affine in `w`, and swapping `u` and `v`
negates it. Over `R³ = Fin 3 → R`, the set where `sarea b c` of the horizontal projection
vanishes is the vertical plane over the line `bc`; with a preorder on `R`, the set where it
has the same strict sign as at a reference point `i` is the open half-space on `i`'s side,
and that half-space misses the plane.

All of this is ring algebra (plus `<` for the half-space). In the upper half-space model of
`H³` these vertical planes are the totally geodesic faces through the far point `∞`; that
reading, the boundary `∂H³ = OnePoint (ℝ × ℝ)` and the metric are in
`QOU/Transcendental/MassTheory/IdealBoundaryGeodesicPlane.lean` and
`TotallyGeodesicFaces.lean` (per-theorem transcendental strangler, bean `qou-tnz6`).

-- Ref: [thurston1978] Ch. 2 §2.3
-- Ref: [ratcliffe] §4.6–4.7
-/

namespace QOU.Core.SignedAreaVerticalPlane

variable {R : Type*} [CommRing R]

/-- **Twice the signed area** of the triangle `(u, v, w)`: the 2-D cross product of `v − u`
and `w − u`. It vanishes exactly when `w` is on the line `uv` (over a domain with `u ≠ v`),
and its sign says on which side. -/
def sarea (u v w : R × R) : R :=
  (v.1 - u.1) * (w.2 - u.2) - (v.2 - u.2) * (w.1 - u.1)

/-- `sarea` as an affine functional of its last argument:
`sarea u v w = (u.2 − v.2)·w.1 + (v.1 − u.1)·w.2 + (u.1 v.2 − u.2 v.1)`. -/
theorem sarea_affine (u v w : R × R) :
    sarea u v w = (u.2 - v.2) * w.1 + (v.1 - u.1) * w.2 + (u.1 * v.2 - u.2 * v.1) := by
  simp only [sarea]; ring

/-- Swapping the two spanning points negates the signed area. -/
theorem sarea_swap (u v w : R × R) : sarea v u w = - sarea u v w := by
  simp only [sarea]; ring

/-- **The vertical plane over the line `bc`**: the points of `R³` whose horizontal
projection `(p 0, p 1)` is on the line through `b` and `c`, at any height. -/
def verticalPlaneThrough (b c : R × R) : Set (Fin 3 → R) :=
  {p | sarea b c (p 0, p 1) = 0}

section Order

variable [Preorder R]

/-- **The oriented vertical half-space** cut by `verticalPlaneThrough b c`, on the side of
the reference point `i`: the two signed areas have a strictly positive product. -/
def verticalHalfSpaceThrough (b c i : R × R) : Set (Fin 3 → R) :=
  {p | 0 < sarea b c i * sarea b c (p 0, p 1)}

/-- The oriented half-space misses its plane: on the plane the signed area is `0`, so the
strict product cannot be positive. -/
theorem verticalHalfSpaceThrough_disjoint_plane (b c i : R × R) :
    Disjoint (verticalHalfSpaceThrough b c i) (verticalPlaneThrough b c) := by
  rw [Set.disjoint_left]
  rintro p hp hpl
  simp only [verticalHalfSpaceThrough, Set.mem_setOf_eq] at hp
  simp only [verticalPlaneThrough, Set.mem_setOf_eq] at hpl
  rw [hpl, mul_zero] at hp
  exact lt_irrefl 0 hp

/-- **The oriented half-space does not depend on the order of the ends of its edge.**
Both factors of `sarea b c i * sarea b c (p 0, p 1)` change sign under the swap. -/
theorem verticalHalfSpaceThrough_swap (b c i : R × R) :
    verticalHalfSpaceThrough c b i = verticalHalfSpaceThrough b c i := by
  ext p
  simp only [verticalHalfSpaceThrough, Set.mem_setOf_eq, sarea_swap b c i,
    sarea_swap b c (p 0, p 1), neg_mul_neg]

end Order

end QOU.Core.SignedAreaVerticalPlane
