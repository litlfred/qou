import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

/-!
# QOU.Core.TetrahedronLayer — a tetrahedron is a pinched layer over a square

Seen along the direction that joins two opposite edges, a tetrahedron `0123` projects onto a square with
diagonals `01` and `23`. Over the point `(x, y)` of the square lies an interval of length
`height x y = min (min x y) (1 - max x y)`, which vanishes exactly on the boundary of the square. The faces
opposite `2` and `3` are its bottom, and the faces opposite `0` and `1` are its top.

So gluing a tetrahedron on along the faces opposite `2` and `3` adds a pinched layer over a square. No
division is needed: the coordinates are in any ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.TetrahedronLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The length of the interval over the point `(x, y)` of the square. -/
def height (x y : R) : R := min (min x y) (1 - max x y)

/-- The point of the tetrahedron at height `h` over `(x, y)`. -/
def point (x y h : R) : Fin 4 → R :=
  ![1 - max x y - h, min x y - h, h + (x - min x y), h + (y - min x y)]

/-- The points at heights between `0` and `height x y` are in the tetrahedron. -/
theorem point_mem {x y h : R} (h0 : 0 ≤ h) (h1 : h ≤ height x y) :
    (∀ i, 0 ≤ point x y h i) ∧ ∑ i, point x y h i = 1 := by
  obtain ⟨h2, h3⟩ := le_min_iff.1 h1
  have h4 := min_add_max x y
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases i
    · change 0 ≤ 1 - max x y - h; linarith
    · change 0 ≤ min x y - h; linarith
    · change 0 ≤ h + (x - min x y); linarith [min_le_left x y]
    · change 0 ≤ h + (y - min x y); linarith [min_le_right x y]
  · rw [Fin.sum_univ_four]
    change 1 - max x y - h + (min x y - h) + (h + (x - min x y)) + (h + (y - min x y)) = 1
    linarith

/-- The place and the height of a point of the tetrahedron. -/
theorem coords_point (x y h : R) : point x y h 1 + point x y h 2 = x ∧
    point x y h 1 + point x y h 3 = y ∧ min (point x y h 2) (point x y h 3) = h := by
  refine ⟨?_, ?_, ?_⟩
  · change min x y - h + (h + (x - min x y)) = x; ring
  · change min x y - h + (h + (y - min x y)) = y; ring
  · change min (h + (x - min x y)) (h + (y - min x y)) = h
    rw [min_add_add_left, min_sub_sub_right, sub_self, add_zero]

/-- **A tetrahedron is a pinched layer over a square**: every point lies at one height over one place. -/
theorem point_coords {p : Fin 4 → R} (h0 : ∀ i, 0 ≤ p i) (h1 : ∑ i, p i = 1) :
    point (p 1 + p 2) (p 1 + p 3) (min (p 2) (p 3)) = p ∧ 0 ≤ min (p 2) (p 3) ∧
      min (p 2) (p 3) ≤ height (p 1 + p 2) (p 1 + p 3) ∧
      height (p 1 + p 2) (p 1 + p 3) - min (p 2) (p 3) = min (p 0) (p 1) := by
  rw [Fin.sum_univ_four] at h1
  have e1 : min (p 1 + p 2) (p 1 + p 3) = p 1 + min (p 2) (p 3) := min_add_add_left _ _ _
  have e2 : max (p 1 + p 2) (p 1 + p 3) = p 1 + max (p 2) (p 3) := max_add_add_left _ _ _
  have e3 := min_add_max (p 2) (p 3)
  have e4 : height (p 1 + p 2) (p 1 + p 3) = min (p 0) (p 1) + min (p 2) (p 3) := by
    rw [height, e1, e2, show 1 - (p 1 + max (p 2) (p 3)) = p 0 + min (p 2) (p 3) by linarith,
      min_add_add_right, min_comm (p 1)]
  refine ⟨funext fun i => ?_, le_min (h0 2) (h0 3), ?_, ?_⟩
  · fin_cases i
    · change 1 - max (p 1 + p 2) (p 1 + p 3) - min (p 2) (p 3) = p 0; rw [e2]; linarith
    · change min (p 1 + p 2) (p 1 + p 3) - min (p 2) (p 3) = p 1; rw [e1]; ring
    · change min (p 2) (p 3) + (p 1 + p 2 - min (p 1 + p 2) (p 1 + p 3)) = p 2; rw [e1]; ring
    · change min (p 2) (p 3) + (p 1 + p 3 - min (p 1 + p 2) (p 1 + p 3)) = p 3; rw [e1]; ring
  · rw [e4]; linarith [le_min (h0 0) (h0 1)]
  · rw [e4]; ring

/-- The layer is pinched exactly on the boundary of the square. -/
theorem height_eq_zero {x y : R} (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    height x y = 0 ↔ x = 0 ∨ y = 0 ∨ x = 1 ∨ y = 1 := by
  constructor
  · intro h
    rcases min_choice (min x y) (1 - max x y) with e | e <;> rw [height, e] at h
    · rcases min_choice x y with e' | e' <;> rw [e'] at h
      · exact .inl h
      · exact .inr (.inl h)
    · rcases max_choice x y with e' | e' <;> rw [e'] at h
      · exact .inr (.inr (.inl (sub_eq_zero.1 h).symm))
      · exact .inr (.inr (.inr (sub_eq_zero.1 h).symm))
  · have h0 : 0 ≤ height x y := le_min (le_min hx hy) (sub_nonneg.2 (max_le hx1 hy1))
    have a : height x y ≤ min x y := min_le_left _ _
    have b : height x y ≤ 1 - max x y := min_le_right _ _
    rintro (h | h | h | h) <;> refine le_antisymm ?_ h0
    · exact h ▸ a.trans (min_le_left _ _)
    · exact h ▸ a.trans (min_le_right _ _)
    · linarith [le_max_left x y]
    · linarith [le_max_right x y]

end QOU.Core.TetrahedronLayer
