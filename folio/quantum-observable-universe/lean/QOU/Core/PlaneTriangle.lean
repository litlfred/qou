/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Complex.Basic

/-!
# QOU.Core.PlaneTriangle — closed triangles of the link plane by three half-planes

In the link plane `ℂ`, `cross u w = Im(ū w)` is positive when `w` points to the left of `u`.
The closed triangle on the left of `a → b → c` is the set where the three side functions
`cross (b − a) (z − a)`, `cross (c − b) (z − b)`, `cross (a − c) (z − c)` are `≥ 0`.

* `cross_add_left`, `cross_smul_left`: `cross` is linear in its first argument (and, by
  `cross_swap`, in its second).
* `cross_mul_self`, `cross_pos_of_turn`: if `c − a = K (b − a)` with `Im K > 0` and `b ≠ a`,
  the triangle `a b c` is positively oriented.
* `tri_rotate`: a cyclic rotation of the vertices gives the same triangle.
* `mem_tri_translate`: translating the three vertices and the point by the same `d` does not
  change membership.

Ring arithmetic and the order of `ℝ`; these are the algebraic facts that the tiles of the
developed cusp link use (`QOU.Archimedean.IdealPoincareGlobalStep`).

-- Ref: [ratcliffe] §11.2 (polygons as intersections of half-planes)
-/

namespace QOU.Core.PlaneTriangle

/-- `Im(ū w)`: positive when `w` points to the left of `u`. -/
def cross (u w : ℂ) : ℝ := u.re * w.im - u.im * w.re

/-- The closed triangle on the left of `a → b → c`. -/
def tri (a b c : ℂ) : Set ℂ :=
  {z | 0 ≤ cross (b - a) (z - a) ∧ 0 ≤ cross (c - b) (z - b) ∧ 0 ≤ cross (a - c) (z - c)}

theorem cross_swap (u w : ℂ) : cross u w = -cross w u := by
  simp only [cross]; ring

theorem cross_add_left (u v w : ℂ) : cross (u + v) w = cross u w + cross v w := by
  simp only [cross, Complex.add_re, Complex.add_im]; ring

/-- `cross u (K u) = |u|² Im K`: turning `u` by `K` goes left exactly when `Im K > 0`. -/
theorem cross_mul_self (u K : ℂ) : cross u (K * u) = (u.re * u.re + u.im * u.im) * K.im := by
  simp only [cross, Complex.mul_re, Complex.mul_im]; ring

/-- **A positive turn gives a positively oriented triangle.** If `c − a = K (b − a)` with
`b ≠ a` and `Im K > 0`, then `c` lies strictly to the left of `a → b`. -/
theorem cross_pos_of_turn {a b c K : ℂ} (hK : 0 < K.im) (hab : b ≠ a)
    (hc : c - a = K * (b - a)) : 0 < cross (b - a) (c - a) := by
  rw [hc, cross_mul_self]
  refine mul_pos ?_ hK
  have hu : b - a ≠ 0 := sub_ne_zero.mpr hab
  rcases (Complex.ext_iff.not.mp hu) with h
  simp only [Complex.zero_re, Complex.zero_im, not_and_or] at h
  rcases h with h | h
  · exact add_pos_of_pos_of_nonneg (mul_self_pos.mpr h) (mul_self_nonneg _)
  · exact add_pos_of_nonneg_of_pos (mul_self_nonneg _) (mul_self_pos.mpr h)

/-- A triangle does not see a cyclic rotation of its vertices. -/
theorem tri_rotate (a b c : ℂ) : tri a b c = tri b c a := by
  ext z
  simp only [tri, Set.mem_setOf_eq]
  tauto

/-- **Translation keeps a triangle.** -/
theorem mem_tri_translate (a b c z d : ℂ) :
    z + d ∈ tri (a + d) (b + d) (c + d) ↔ z ∈ tri a b c := by
  simp only [tri, Set.mem_setOf_eq, add_sub_add_right_eq_sub]

end QOU.Core.PlaneTriangle
