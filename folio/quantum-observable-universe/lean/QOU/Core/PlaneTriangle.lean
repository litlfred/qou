/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.PlaneTriangle — closed triangles of the link plane by three half-planes

In the link plane `ℂ`, `cross u w = Im(ū w)` is positive when `w` points to the left of `u`.
The closed triangle on the left of `a → b → c` is the set where the three side functions
`cross (b − a) (z − a)`, `cross (c − b) (z − b)`, `cross (a − c) (z − c)` are `≥ 0`.

* `cross_add_left`, `cross_smul_left`: `cross` is linear in its first argument (and, by
  `cross_swap`, in its second).
* `cross_mul_self`, `cross_pos_of_turn`: if `c − a = K (b − a)` with `Im K > 0` and `b ≠ a`,
  the triangle `a b c` is positively oriented.
* `side_sum`, `mem_tri_cases`: the side functions add up to the orientation, and a point of a
  positively oriented triangle is inside it, inside exactly one side, or a vertex
  (`eq_zero_of_cross_eq_zero`: two non-parallel lines meet once).
* `tri_rotate`, `triInt_rotate`: a cyclic rotation of the vertices gives the same closed and
  open (`triInt`) triangle.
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

/-- The open triangle: all three side functions positive. -/
def triInt (a b c : ℂ) : Set ℂ :=
  {z | 0 < cross (b - a) (z - a) ∧ 0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c)}

theorem triInt_rotate (a b c : ℂ) : triInt a b c = triInt b c a := by
  ext z
  simp only [triInt, Set.mem_setOf_eq]
  tauto

theorem triInt_subset (a b c : ℂ) : triInt a b c ⊆ tri a b c :=
  fun _ h => ⟨h.1.le, h.2.1.le, h.2.2.le⟩

/-- **Translation keeps a triangle.** -/
theorem mem_tri_translate (a b c z d : ℂ) :
    z + d ∈ tri (a + d) (b + d) (c + d) ↔ z ∈ tri a b c := by
  simp only [tri, Set.mem_setOf_eq, add_sub_add_right_eq_sub]

/-- Two non-parallel directions pin a vector down: if `w` is parallel to both `u` and `v`
and `cross u v ≠ 0`, then `w = 0`. -/
theorem eq_zero_of_cross_eq_zero {u v w : ℂ} (hu : cross u w = 0) (hv : cross v w = 0)
    (huv : cross u v ≠ 0) : w = 0 := by
  have h1 : w.re * cross u v = 0 := by
    unfold cross at *; linear_combination v.re * hu - u.re * hv
  have h2 : w.im * cross u v = 0 := by
    unfold cross at *; linear_combination v.im * hu - u.im * hv
  exact Complex.ext ((mul_eq_zero.mp h1).resolve_right huv)
    ((mul_eq_zero.mp h2).resolve_right huv)

/-- The three side functions add up to the orientation `cross (b − a) (c − a)`. -/
theorem side_sum (a b c z : ℂ) :
    cross (b - a) (z - a) + cross (c - b) (z - b) + cross (a - c) (z - c) =
      cross (b - a) (c - a) := by
  simp only [cross, Complex.sub_re, Complex.sub_im]; ring

/-- **The points of a positively oriented triangle**: inner points, inner points of exactly
one side (the other two side functions positive), and the three vertices. -/
theorem mem_tri_cases {a b c z : ℂ} (ho : 0 < cross (b - a) (c - a)) (hz : z ∈ tri a b c) :
    (0 < cross (b - a) (z - a) ∧ 0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c)) ∨
    (cross (b - a) (z - a) = 0 ∧ 0 < cross (c - b) (z - b) ∧ 0 < cross (a - c) (z - c)) ∨
    (cross (c - b) (z - b) = 0 ∧ 0 < cross (a - c) (z - c) ∧ 0 < cross (b - a) (z - a)) ∨
    (cross (a - c) (z - c) = 0 ∧ 0 < cross (b - a) (z - a) ∧ 0 < cross (c - b) (z - b)) ∨
    z = a ∨ z = b ∨ z = c := by
  obtain ⟨h1, h2, h3⟩ := hz
  have hsum := side_sum a b c z
  -- Each side function is its value at the next vertex plus a multiple along the side.
  have s1 : ∀ w, cross (b - a) (w - a) = cross (b - a) (w - b) := by
    intro w; simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have s2 : ∀ w, cross (c - b) (w - b) = cross (c - b) (w - c) := by
    intro w; simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have s3 : ∀ w, cross (a - c) (w - c) = cross (a - c) (w - a) := by
    intro w; simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  rcases h1.lt_or_eq with p1 | p1 <;> rcases h2.lt_or_eq with p2 | p2 <;>
    rcases h3.lt_or_eq with p3 | p3
  · exact Or.inl ⟨p1, p2, p3⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨p3.symm, p1, p2⟩)))
  · exact Or.inr (Or.inr (Or.inl ⟨p2.symm, p3, p1⟩))
  · -- on the sides `bc` and `ca`: the vertex `c`
    refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ?_)))))
    have := eq_zero_of_cross_eq_zero (u := c - b) (v := a - c) (w := z - c)
      (by rw [← s2]; exact p2.symm) p3.symm (by
        have : cross (c - b) (a - c) = cross (b - a) (c - a) := by
          simp only [cross, Complex.sub_re, Complex.sub_im]; ring
        rw [this]; exact ho.ne')
    exact sub_eq_zero.mp this
  · exact Or.inr (Or.inl ⟨p1.symm, p2, p3⟩)
  · -- on the sides `ab` and `ca`: the vertex `a`
    refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_))))
    have := eq_zero_of_cross_eq_zero (u := b - a) (v := a - c) (w := z - a) p1.symm
      (by rw [← s3]; exact p3.symm) (by
        have : cross (b - a) (a - c) = -cross (b - a) (c - a) := by
          simp only [cross, Complex.sub_re, Complex.sub_im]; ring
        rw [this]; exact neg_ne_zero.mpr ho.ne')
    exact sub_eq_zero.mp this
  · -- on the sides `ab` and `bc`: the vertex `b`
    refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_)))))
    have := eq_zero_of_cross_eq_zero (u := b - a) (v := c - b) (w := z - b)
      (by rw [← s1]; exact p1.symm) p2.symm (by
        have : cross (b - a) (c - b) = cross (b - a) (c - a) := by
          simp only [cross, Complex.sub_re, Complex.sub_im]; ring
        rw [this]; exact ho.ne')
    exact sub_eq_zero.mp this
  · exfalso
    rw [← p1, ← p2, ← p3] at hsum
    simp at hsum
    exact ho.ne' hsum.symm

end QOU.Core.PlaneTriangle
