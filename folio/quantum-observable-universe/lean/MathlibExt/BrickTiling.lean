import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.Linarith

/-!
# The brick tiling of the plane

Tile the plane by unit bricks, with every second row shifted by half a brick. Every point lies in some
closed brick, and in at most three of them: at most two in a row, and if it lies on the line between
two rows then it is at an end of a brick in at most one of them. The first coordinate is doubled, so
that no fraction appears and the statements hold over any ordered ring with a floor function.

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

namespace MathlibExt

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]

/-- The point `(t, y)`, with `t` twice the first coordinate, lies in the closed brick `b`. -/
def InBrick (b : ℤ × ℤ) (t y : R) : Prop :=
  ((2 * b.1 + b.2 : ℤ) : R) ≤ t ∧ t ≤ ((2 * b.1 + b.2 + 2 : ℤ) : R) ∧
    (b.2 : R) ≤ y ∧ y ≤ ((b.2 + 1 : ℤ) : R)

/-- Every point lies in a brick. -/
theorem exists_inBrick (t y : R) : ∃ b, InBrick b t y := by
  have h1 := Int.floor_le t
  have h2 := (Int.lt_floor_add_one t).le
  have h3 := Int.floor_le y
  have h4 := (Int.lt_floor_add_one y).le
  refine ⟨((⌊t⌋ - ⌊y⌋) / 2, ⌊y⌋), ?_, ?_, h3, by push_cast; exact h4⟩
  · exact le_trans (Int.cast_le.2 (by dsimp only; omega)) h1
  · refine h2.trans ?_
    have : ⌊t⌋ + 1 ≤ 2 * ((⌊t⌋ - ⌊y⌋) / 2) + ⌊y⌋ + 2 := by omega
    exact_mod_cast this

/-- **At most three closed bricks meet.** Among four bricks that contain a point two are equal. -/
theorem inBrick_four {a b c d : ℤ × ℤ} {t y : R} (ha : InBrick a t y) (hb : InBrick b t y)
    (hc : InBrick c t y) (hd : InBrick d t y) :
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by
  have h1 := Int.floor_le_ceil t
  have h2 := Int.floor_le_ceil y
  have key : ∃ p q r : ℤ × ℤ, ∀ e, InBrick e t y → e = p ∨ e = q ∨ e = r := by
    have hb : ∀ e : ℤ × ℤ, InBrick e t y → 2 * e.1 + e.2 ≤ ⌊t⌋ ∧ ⌈t⌉ ≤ 2 * e.1 + e.2 + 2 ∧
        e.2 ≤ ⌊y⌋ ∧ ⌈y⌉ ≤ e.2 + 1 := fun e he =>
      ⟨Int.le_floor.2 he.1, Int.ceil_le.2 he.2.1, Int.le_floor.2 he.2.2.1, Int.ceil_le.2 he.2.2.2⟩
    rcases Int.even_or_odd' (⌊t⌋ - ⌊y⌋) with ⟨k, hk | hk⟩
    · refine ⟨(k, ⌊y⌋), (k - 1, ⌊y⌋), (k, ⌊y⌋ - 1), fun e he => ?_⟩
      have := hb e he
      simp only [Prod.ext_iff]
      omega
    · refine ⟨(k, ⌊y⌋), (k + 1, ⌊y⌋ - 1), (k, ⌊y⌋ - 1), fun e he => ?_⟩
      have := hb e he
      simp only [Prod.ext_iff]
      omega
  obtain ⟨p, q, r, key⟩ := key
  rcases key _ ha with rfl | rfl | rfl <;> rcases key _ hb with rfl | rfl | rfl <;>
    rcases key _ hc with rfl | rfl | rfl <;> rcases key _ hd with rfl | rfl | rfl <;> simp

end MathlibExt
