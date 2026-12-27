import QOU.Core.Pillowcase

/-!
# QOU.Core.PillowSquares — the pillowcase as two squares

The two squares `[0, 1] × [0, 1]` and `[1, 2] × [0, 1]` contain every orbit of the group of the pillowcase. Two of their points are in one orbit only if they
are equal, if they lie on the sides `x = 0` and `x = 2`, or if they lie on a side `y = 0` or `y = 1` that is folded at its midpoint.

* `PillowRel.exists_mem_squares`, `PillowRel.eq_or_side`.
-/

set_option autoImplicit false

namespace QOU.Core.PillowRel

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Every orbit meets the two squares.** -/
theorem exists_mem_squares [FloorRing R] (x : R × R) : ∃ y, PillowRel x y ∧ 0 ≤ y.1 ∧ y.1 ≤ 2 ∧ 0 ≤ y.2 ∧ y.2 ≤ 1 := by
  obtain ⟨y, h, h1, h2, h3⟩ := exists_mem_triangle x
  rcases le_total y.2 1 with h4 | h4
  · exact ⟨y, h, h1, by linarith, h2, h4⟩
  · have h' : PillowRel y (2 - y.1, 2 - y.2) := ⟨1, 1, .inr ⟨by push_cast; ring, by push_cast; ring⟩⟩
    exact ⟨_, h.trans h', by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith, by dsimp only; linarith⟩

/-- **The identifications on the two squares.** -/
theorem eq_or_side {x y : R × R} (h : PillowRel x y) (x0 : 0 ≤ x.1) (x1 : x.1 ≤ 2) (x2 : 0 ≤ x.2) (x3 : x.2 ≤ 1)
    (y0 : 0 ≤ y.1) (y1 : y.1 ≤ 2) (y2 : 0 ≤ y.2) (y3 : y.2 ≤ 1) :
    x = y ∨ (((x.1 = 0 ∧ y.1 = 2) ∨ (x.1 = 2 ∧ y.1 = 0)) ∧ x.2 = y.2) ∨ (((x.2 = 0 ∧ y.2 = 0) ∨ (x.2 = 1 ∧ y.2 = 1)) ∧ x.1 + y.1 = 2) := by
  have cast : ∀ {i j : ℤ}, (i : R) < j → i < j := fun h => Int.cast_lt.1 h
  obtain ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := h
  · have a1 : m < 2 := cast (by push_cast; linarith)
    have a2 : -2 < m := cast (by push_cast; linarith)
    have b1 : n < 1 := cast (by push_cast; linarith)
    have b2 : -1 < n := cast (by push_cast; linarith)
    obtain rfl : n = 0 := by omega
    push_cast at h2
    obtain rfl | rfl | rfl : m = -1 ∨ m = 0 ∨ m = 1 := by omega
    all_goals push_cast at h1
    · exact .inr (.inl ⟨.inr ⟨by linarith, by linarith⟩, by linarith⟩)
    · exact .inl (Prod.ext (by linarith) (by linarith))
    · exact .inr (.inl ⟨.inl ⟨by linarith, by linarith⟩, by linarith⟩)
  · have a1 : m < 3 := cast (by push_cast; linarith)
    have a2 : -1 < m := cast (by push_cast; linarith)
    have b1 : n < 2 := cast (by push_cast; linarith)
    have b2 : -1 < n := cast (by push_cast; linarith)
    obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
    · push_cast at h2
      obtain rfl | rfl | rfl : m = 0 ∨ m = 1 ∨ m = 2 := by omega
      all_goals push_cast at h1
      · exact .inl (Prod.ext (by linarith) (by linarith))
      · exact .inr (.inr ⟨.inl ⟨by linarith, by linarith⟩, by linarith⟩)
      · exact .inl (Prod.ext (by linarith) (by linarith))
    · push_cast at h2
      obtain rfl | rfl | rfl : m = 0 ∨ m = 1 ∨ m = 2 := by omega
      all_goals push_cast at h1
      · exact .inl (Prod.ext (by linarith) (by linarith))
      · exact .inr (.inr ⟨.inr ⟨by linarith, by linarith⟩, by linarith⟩)
      · exact .inl (Prod.ext (by linarith) (by linarith))

end QOU.Core.PillowRel
