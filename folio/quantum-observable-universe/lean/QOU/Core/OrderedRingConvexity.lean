/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.OrderedRingConvexity — sign facts for convex combinations and binary quadratics

Three order facts used by the ideal-tetrahedron volume-concavity files. They were stated over `ℝ`
there and proved twice; they hold over any strictly ordered commutative ring.

* `convex_combo_pos`, `convex_combo_lt`: a convex combination `a x + b y` (`a, b ≥ 0`,
  `a + b = 1`) of two positive numbers is positive, and of two numbers below `c` is below `c`.
* `quadratic_neg_of_lead_neg_of_det_pos`: a binary quadratic form with negative leading
  coefficient and positive determinant is negative on every nonzero vector. The proof is the
  completed square `A Q = (A x + B y)² + (A C − B²) y²`, with no division.

Ring arithmetic and the order only (strangler bean qou-tnz6: algebraic declarations moved out of
`QOU/Transcendental/`).
-/

namespace QOU.Core.OrderedRingConvexity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A convex combination of two positive elements is positive. -/
theorem convex_combo_pos {a b x y : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (hx : 0 < x) (hy : 0 < y) : 0 < a * x + b * y := by
  rcases ha.lt_or_eq with ha' | ha'
  · have h1 : 0 < a * x := mul_pos ha' hx
    have h2 : 0 ≤ b * y := mul_nonneg hb hy.le
    linarith
  · have hb1 : b = 1 := by rw [← ha', zero_add] at hab; exact hab
    rw [← ha', zero_mul, zero_add, hb1, one_mul]
    exact hy

/-- A convex combination of two elements below `c` is below `c`. -/
theorem convex_combo_lt {a b x y c : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (hx : x < c) (hy : y < c) : a * x + b * y < c := by
  have h := convex_combo_pos ha hb hab (sub_pos.mpr hx) (sub_pos.mpr hy)
  have e : a * (c - x) + b * (c - y) = c - (a * x + b * y) := by
    linear_combination c * hab
  rw [e] at h
  exact sub_pos.mp h

/-- **A binary quadratic form with negative leading entry and positive determinant is negative
definite**: `A x² + 2 B x y + C y² < 0` for `(x, y) ≠ 0`. -/
theorem quadratic_neg_of_lead_neg_of_det_pos {A B C x y : R}
    (hA : A < 0) (hdet : 0 < A * C - B ^ 2) (hxy : x ≠ 0 ∨ y ≠ 0) :
    A * x ^ 2 + 2 * B * x * y + C * y ^ 2 < 0 := by
  have key : A * (A * x ^ 2 + 2 * B * x * y + C * y ^ 2)
      = (A * x + B * y) ^ 2 + (A * C - B ^ 2) * y ^ 2 := by ring
  rcases eq_or_ne y 0 with rfl | hy
  · have hx : x ≠ 0 := by
      rcases hxy with h | h
      · exact h
      · exact absurd rfl h
    have hx2 : 0 < x ^ 2 := by positivity
    nlinarith
  · have hy2 : 0 < y ^ 2 := by positivity
    have hpos : 0 < (A * x + B * y) ^ 2 + (A * C - B ^ 2) * y ^ 2 := by
      have h1 := sq_nonneg (A * x + B * y)
      have h2 : 0 < (A * C - B ^ 2) * y ^ 2 := mul_pos hdet hy2
      linarith
    nlinarith [key, hpos]

end QOU.Core.OrderedRingConvexity
