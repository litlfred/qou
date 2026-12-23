import QOU.Core.CuspLinkTiles
import QOU.Core.PlaneTriangle

/-!
# QOU.Core.TetFaceCorners — faces and corners of a tetrahedron, and two lines in a plane

Finite facts about the four vertices of a tetrahedron, decided by enumeration, and two facts of ordered algebra: numbers
with the same sign vanish together, and two lines through a point with independent directions meet only there.
-/

set_option autoImplicit false

namespace QOU.Core.TetFaceCorners

open QOU.Core.CuspLinkTiles QOU.Core.PlaneTriangle

/-- The edge of the link triangle of `m` opposite `k` has the corners `l` and `d`. -/
theorem linkEdge_cases (m k l d : Fin 4) (h1 : m ≠ k) (h2 : l ≠ m) (h3 : l ≠ k) (h4 : d ≠ m) (h5 : d ≠ k) (h6 : l ≠ d) :
    linkEdge m k = (l, d) ∨ linkEdge m k = (d, l) := by
  revert m k l d; decide

/-- The two vertices other than `k` and `l`. -/
theorem exists_other (k l : Fin 4) (h : k ≠ l) : ∃ m d, m ≠ k ∧ m ≠ l ∧ d ≠ k ∧ d ≠ l ∧ d ≠ m := by
  revert k l; decide

/-- Three vertices leave out one vertex. -/
theorem exists_fourth (a b c : Fin 4) (h1 : a ≠ b) (h2 : c ≠ a) (h3 : c ≠ b) :
    ∃ m, ∀ k, k ≠ m → k = a ∨ k = b ∨ k = c := by
  revert a b c; decide

/-- Numbers with the same sign vanish together. -/
theorem eq_zero_iff_of_sign {R : Type*} [LinearOrder R] [Zero R] {a b : R} (h1 : 0 < a ↔ 0 < b) (h2 : a < 0 ↔ b < 0) : a = 0 ↔ b = 0 := by
  constructor <;> intro h
  · exact le_antisymm (not_lt.1 fun h' => (h1.2 h').ne' h) (not_lt.1 fun h' => (h2.2 h').ne h)
  · exact le_antisymm (not_lt.1 fun h' => (h1.1 h').ne' h) (not_lt.1 fun h' => (h2.1 h').ne h)

/-- Two lines through `s` with independent directions meet in `s` only. -/
theorem eq_of_cross_eq_zero {u v w : ℂ} (h : cross u v ≠ 0) (h1 : cross u w = 0) (h2 : cross v w = 0) : w = 0 := by
  simp only [cross] at h h1 h2
  apply Complex.ext
  · refine (mul_eq_zero.1 (?_ : (u.re * v.im - u.im * v.re) * w.re = 0)).resolve_left h
    linear_combination v.re * h1 - u.re * h2
  · refine (mul_eq_zero.1 (?_ : (u.re * v.im - u.im * v.re) * w.im = 0)).resolve_left h
    linear_combination v.im * h1 - u.im * h2

end QOU.Core.TetFaceCorners
