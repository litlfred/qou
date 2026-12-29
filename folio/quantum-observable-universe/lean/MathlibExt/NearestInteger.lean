import Mathlib.Algebra.Order.Round
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The distance to the nearest integer

`distZ x = |x - round x|` in an ordered commutative ring with a floor function. It is even, it does
not change under translation by an integer, and it satisfies the triangle inequality. No division is
used; in particular the bound by one half is `2 * distZ x ≤ 1`.
-/

set_option autoImplicit false

namespace MathlibExt.NearestInteger

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [FloorRing R]

/-- The distance to the nearest integer. -/
def distZ (x : R) : R := |x - round x|

theorem distZ_int_sub (n : ℤ) (x : R) : distZ (n - x) = distZ x := by
  refine le_antisymm ?_ ?_
  · refine (round_le _ (n - round x)).trans (le_of_eq ?_)
    rw [distZ, ← abs_neg (x - round x)]; congr 1; push_cast; ring
  · refine (round_le _ (n - round ((n : R) - x))).trans (le_of_eq ?_)
    rw [distZ, ← abs_neg ((n : R) - x - _)]; congr 1; push_cast; ring

theorem distZ_neg (x : R) : distZ (-x) = distZ x := by
  simpa using distZ_int_sub 0 x

theorem distZ_pos {x : R} (h : ∀ n : ℤ, x ≠ n) : 0 < distZ x :=
  abs_pos.2 (sub_ne_zero.2 (h _))

theorem two_mul_distZ_le (x : R) : 2 * distZ x ≤ 1 := by
  rw [distZ, abs_sub_round_eq_min]
  linarith [min_le_left (Int.fract x) (1 - Int.fract x),
    min_le_right (Int.fract x) (1 - Int.fract x)]

theorem distZ_sub_le (x y : R) : distZ (x - y) ≤ distZ x + distZ y := by
  refine (round_le _ (round x - round y)).trans ?_
  have := abs_sub (x - round x) (y - round y)
  unfold distZ
  refine le_trans (le_of_eq ?_) this
  congr 1; push_cast; ring

end MathlibExt.NearestInteger
