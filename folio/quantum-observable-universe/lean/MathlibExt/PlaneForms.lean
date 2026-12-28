import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Order.Interval.Set.Defs

/-!
# The determinant of `2 × 2` matrices as a quadratic form

Polynomial identities over a commutative ring for the determinant of `2 × 2` matrices in four coordinates.

* `GeneralLinear.tr3_adjMul`: the invariant `3`-form, without denominators, is the determinant of four vectors.
* `GeneralLinear.vertexValues`: the values of the quadratic form and of its polar form at the vertices of a simplex.
* `IdealSimplex.simplexQuad`: the quadratic form in the barycentric coordinates of a simplex, with a lower bound.
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

variable {R : Type*} [CommRing R]

/-- The determinant of a self-adjoint operator, in coordinates. -/
def detForm (x : Fin 4 → R) : R := x 0 * x 1 - x 2 ^ 2 - x 3 ^ 2

/-- The polar form of the determinant. -/
def polarForm (x y : Fin 4 → R) : R := x 0 * y 1 + x 1 * y 0 - 2 * (x 2 * y 2 + x 3 * y 3)

/-- The determinant of four vectors over a commutative ring. -/
def det4 (x y z w : Fin 4 → R) : R :=
  x 0 * (y 1 * (z 2 * w 3 - z 3 * w 2) - y 2 * (z 1 * w 3 - z 3 * w 1) + y 3 * (z 1 * w 2 - z 2 * w 1)) -
    x 1 * (y 0 * (z 2 * w 3 - z 3 * w 2) - y 2 * (z 0 * w 3 - z 3 * w 0) + y 3 * (z 0 * w 2 - z 2 * w 0)) +
    x 2 * (y 0 * (z 1 * w 3 - z 3 * w 1) - y 1 * (z 0 * w 3 - z 3 * w 0) + y 3 * (z 0 * w 1 - z 1 * w 0)) -
    x 3 * (y 0 * (z 1 * w 2 - z 2 * w 1) - y 1 * (z 0 * w 2 - z 2 * w 0) + y 2 * (z 0 * w 1 - z 1 * w 0))

/-- `tr(P Q S) - tr(P S Q)` for `2 × 2` matrices, with the entries in the order `00, 11, 01, 10`. -/
def tr3 (P Q S : Fin 4 → R) : R :=
  (P 2 * Q 3 - P 3 * Q 2) * S 0 + (P 3 * Q 2 - P 2 * Q 3) * S 1 +
    ((P 3 * Q 0 + P 1 * Q 3) - (Q 3 * P 0 + Q 1 * P 3)) * S 2 +
    ((P 0 * Q 2 + P 2 * Q 1) - (Q 0 * P 2 + Q 2 * P 1)) * S 3

/-- The product of the adjugate of `a` with `x`. -/
def adjMul (a x : Fin 4 → R) : Fin 4 → R :=
  ![a 1 * x 0 - a 2 * x 3, a 0 * x 1 - a 3 * x 2, a 1 * x 2 - a 2 * x 1, a 0 * x 3 - a 3 * x 0]

/-- The polynomial identity behind the invariant `3`-form of `2 × 2` matrices. -/
theorem tr3_adjMul (a x y z : Fin 4 → R) :
    tr3 (adjMul a x) (adjMul a y) (adjMul a z) = -((a 0 * a 1 - a 2 * a 3) * det4 a x y z) := by
  simp only [tr3, adjMul, det4, Matrix.cons_val]
  ring

/-- The values of the determinant and of its polar form on four vectors. -/
def vertexValues (x : Fin 4 → Fin 4 → R) : Fin 10 → R :=
  ![detForm (x 0), detForm (x 1), detForm (x 2), detForm (x 3), polarForm (x 0) (x 1), polarForm (x 0) (x 2), polarForm (x 0) (x 3), polarForm (x 1) (x 2),
    polarForm (x 1) (x 3), polarForm (x 2) (x 3)]

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The polar form is positive on the open cone. -/
theorem polarForm_pos {x y : Fin 4 → R} (hx : 0 < x 0 ∧ 0 < x 1 ∧ 0 < detForm x) (hy : 0 < y 0 ∧ 0 < y 1 ∧ 0 < detForm y) : 0 < polarForm x y := by
  have h : 0 < x 1 * y 1 * polarForm x y := by
    have e : x 1 * y 1 * polarForm x y = y 1 ^ 2 * detForm x + x 1 ^ 2 * detForm y + (y 1 * x 2 - x 1 * y 2) ^ 2 + (y 1 * x 3 - x 1 * y 3) ^ 2 := by
      unfold polarForm detForm; ring
    rw [e]
    have := mul_pos (pow_pos hy.2.1 2) hx.2.2
    have := mul_pos (pow_pos hx.2.1 2) hy.2.2
    positivity
  exact (pos_iff_pos_of_mul_pos h).1 (mul_pos hx.2.1 hy.2.1)

end Ordered

end MathlibExt.GeneralLinear

namespace MathlibExt.IdealSimplex

open Set

variable {R : Type*} [CommRing R]

/-- The quadratic form with the values `m 0, …, m 3` at the vertices of a simplex and the polar values `m 4, …, m 9`,
at the point with the coordinates `(r, s, t)`. -/
def simplexQuad (m : Fin 10 → R) (x : R × R × R) : R :=
  m 0 * (1 - x.2.2) ^ 2 + m 1 * (x.2.2 * (1 - x.2.1)) ^ 2 + m 2 * (x.2.2 * x.2.1 * (1 - x.1)) ^ 2 +
    m 3 * (x.2.2 * x.2.1 * x.1) ^ 2 + m 4 * ((1 - x.2.2) * (x.2.2 * (1 - x.2.1))) +
    m 5 * ((1 - x.2.2) * (x.2.2 * x.2.1 * (1 - x.1))) + m 6 * ((1 - x.2.2) * (x.2.2 * x.2.1 * x.1)) +
    m 7 * (x.2.2 * (1 - x.2.1) * (x.2.2 * x.2.1 * (1 - x.1))) + m 8 * (x.2.2 * (1 - x.2.1) * (x.2.2 * x.2.1 * x.1)) +
    m 9 * (x.2.2 * x.2.1 * (1 - x.1) * (x.2.2 * x.2.1 * x.1))

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- A lower bound for the quadratic form when the polar form is at least `δ` at each pair of vertices. -/
theorem simplexQuad_ge {δ : R} {m : Fin 10 → R} (h₀ : ∀ i, i.1 < 4 → 0 ≤ m i) (h : ∀ i, 4 ≤ i.1 → δ ≤ m i)
    {r s t : R} (hr : r ∈ Icc (0 : R) 1) (hs : s ∈ Icc (0 : R) 1) (ht : t ∈ Icc (0 : R) 1) :
    δ * (t * ((1 - t) + t * (s * ((1 - s) + s * (r * (1 - r)))))) ≤ simplexQuad m (r, s, t) := by
  have r1 := sub_nonneg.2 hr.2
  have s1 := sub_nonneg.2 hs.2
  have t1 := sub_nonneg.2 ht.2
  have r0 := hr.1
  have s0 := hs.1
  have t0 := ht.1
  have key (i : Fin 10) (hi : 4 ≤ i.1) (y : R) (hy : 0 ≤ y) : δ * y ≤ m i * y := mul_le_mul_of_nonneg_right (h i hi) hy
  have k4 := key 4 (by decide) ((1 - t) * (t * (1 - s))) (by positivity)
  have k5 := key 5 (by decide) ((1 - t) * (t * s * (1 - r))) (by positivity)
  have k6 := key 6 (by decide) ((1 - t) * (t * s * r)) (by positivity)
  have k7 := key 7 (by decide) (t * (1 - s) * (t * s * (1 - r))) (by positivity)
  have k8 := key 8 (by decide) (t * (1 - s) * (t * s * r)) (by positivity)
  have k9 := key 9 (by decide) (t * s * (1 - r) * (t * s * r)) (by positivity)
  have z0 := mul_nonneg (h₀ 0 (by decide)) (sq_nonneg (1 - t))
  have z1 := mul_nonneg (h₀ 1 (by decide)) (sq_nonneg (t * (1 - s)))
  have z2 := mul_nonneg (h₀ 2 (by decide)) (sq_nonneg (t * s * (1 - r)))
  have z3 := mul_nonneg (h₀ 3 (by decide)) (sq_nonneg (t * s * r))
  simp only [simplexQuad]
  linear_combination k4 + k5 + k6 + k7 + k8 + k9 + z0 + z1 + z2 + z3

/-- The quadratic form is positive when all ten values are positive. -/
theorem simplexQuad_pos {m : Fin 10 → R} (h : ∀ i, 0 < m i) {r s t : R} (r0 : 0 ≤ r) (r1 : r ≤ 1) (s0 : 0 ≤ s) (s1 : s ≤ 1)
    (t0 : 0 ≤ t) (t1 : t ≤ 1) : 0 < simplexQuad m (r, s, t) := by
  have r1 := sub_nonneg.2 r1
  have s1 := sub_nonneg.2 s1
  have t1 := sub_nonneg.2 t1
  have h' (i : Fin 10) := (h i).le
  set c := min (min (m 0) (m 1)) (min (m 2) (m 3))
  have hc : 0 < c := lt_min (lt_min (h 0) (h 1)) (lt_min (h 2) (h 3))
  have c0 : c ≤ m 0 := (min_le_left _ _).trans (min_le_left _ _)
  have c1 : c ≤ m 1 := (min_le_left _ _).trans (min_le_right _ _)
  have c2 : c ≤ m 2 := (min_le_right _ _).trans (min_le_left _ _)
  have c3 : c ≤ m 3 := (min_le_right _ _).trans (min_le_right _ _)
  have p4 := mul_nonneg (h' 4) (show 0 ≤ (1 - t) * (t * (1 - s)) by positivity)
  have p5 := mul_nonneg (h' 5) (show 0 ≤ (1 - t) * (t * s * (1 - r)) by positivity)
  have p6 := mul_nonneg (h' 6) (show 0 ≤ (1 - t) * (t * s * r) by positivity)
  have p7 := mul_nonneg (h' 7) (show 0 ≤ t * (1 - s) * (t * s * (1 - r)) by positivity)
  have p8 := mul_nonneg (h' 8) (show 0 ≤ t * (1 - s) * (t * s * r) by positivity)
  have p9 := mul_nonneg (h' 9) (show 0 ≤ t * s * (1 - r) * (t * s * r) by positivity)
  have q0 := mul_le_mul_of_nonneg_right c0 (sq_nonneg (1 - t))
  have q1 := mul_le_mul_of_nonneg_right c1 (sq_nonneg (t * (1 - s)))
  have q2 := mul_le_mul_of_nonneg_right c2 (sq_nonneg (t * s * (1 - r)))
  have q3 := mul_le_mul_of_nonneg_right c3 (sq_nonneg (t * s * r))
  have k : c * 1 ≤ c * (4 * ((1 - t) ^ 2 + (t * (1 - s)) ^ 2 + (t * s * (1 - r)) ^ 2 + (t * s * r) ^ 2)) := by
    refine mul_le_mul_of_nonneg_left ?_ hc.le
    nlinarith [sq_nonneg ((1 - t) - t * (1 - s)), sq_nonneg ((1 - t) - t * s * (1 - r)), sq_nonneg ((1 - t) - t * s * r),
      sq_nonneg (t * (1 - s) - t * s * (1 - r)), sq_nonneg (t * (1 - s) - t * s * r), sq_nonneg (t * s * (1 - r) - t * s * r)]
  simp only [simplexQuad]
  linarith

end MathlibExt.IdealSimplex
