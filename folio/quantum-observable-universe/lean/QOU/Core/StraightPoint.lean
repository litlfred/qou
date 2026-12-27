import QOU.Core.CornerSimplex
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

/-!
# Straight simplices in the projective chart of the upper half space

A point `(x, y, t)` of the upper half space has the projective coordinates `(x, y, x² + y² + t²)`. In these coordinates the straight simplices are
the affine simplices, and an ideal point is a point with `t = 0`. For vertices `v` and a point `q` of the corner simplex, `meanCoord v q 0` and
`meanCoord v q 1` are the first two coordinates, and `rad v q` is the square of the height. Everything holds over a commutative ring; the sign of
`rad` needs an order.
-/

set_option autoImplicit false

namespace QOU.Core.StraightPoint

open QOU.Core.CornerSimplex

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The barycentric coordinates of a point of the corner simplex. -/
def baryCoord (q : Fin n → R) : Fin (n + 1) → R := Fin.cons (1 - ∑ j, q j) q

/-- The mean of the coordinate `k` of the vertices. -/
def meanCoord (v : Fin (n + 1) → Fin 3 → R) (q : Fin n → R) (k : Fin 3) : R := ∑ i, baryCoord q i * v i k

/-- The square of the height. -/
def rad (v : Fin (n + 1) → Fin 3 → R) (q : Fin n → R) : R :=
  ∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) - meanCoord v q 0 ^ 2 - meanCoord v q 1 ^ 2

theorem sum_baryCoord (q : Fin n → R) : ∑ i, baryCoord q i = 1 := by rw [Fin.sum_univ_succ]; simp [baryCoord]

/-- **The square of the height as a mean of squares.** -/
theorem rad_eq (v : Fin (n + 1) → Fin 3 → R) (q : Fin n → R) :
    rad v q = ∑ i, baryCoord q i * (v i 2 ^ 2 + (v i 0 - meanCoord v q 0) ^ 2 + (v i 1 - meanCoord v q 1) ^ 2) := by
  have h : ∀ a b : R, ∑ i, baryCoord q i * (v i 2 ^ 2 + (v i 0 - a) ^ 2 + (v i 1 - b) ^ 2) =
      ∑ i, baryCoord q i * (v i 0 ^ 2 + v i 1 ^ 2 + v i 2 ^ 2) - 2 * a * meanCoord v q 0 - 2 * b * meanCoord v q 1 + (a ^ 2 + b ^ 2) * ∑ i, baryCoord q i := fun a b => by
    simp only [meanCoord, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [h, sum_baryCoord, rad]; ring

/-- The barycentric coordinates of a point of a face. -/
theorem baryCoord_face (i : Fin 4) (r : Fin 2 → R) : baryCoord (face i r) i = 0 ∧ ∀ j, baryCoord (face i r) (i.succAbove j) = baryCoord r j := by
  have s : ∀ a b c : R, ∑ j, ![a, b, c] j = a + b + c := fun a b c => Fin.sum_univ_three _
  fin_cases i <;> refine ⟨?_, fun j => ?_⟩
  · show 1 - ∑ j, ![1 - r 0 - r 1, r 0, r 1] j = 0; rw [s]; ring
  · fin_cases j
    · show 1 - r 0 - r 1 = 1 - ∑ j, r j; rw [Fin.sum_univ_two]; ring
    · rfl
    · rfl
  · rfl
  · fin_cases j
    · show 1 - ∑ j, ![0, r 0, r 1] j = 1 - ∑ j, r j; rw [s, Fin.sum_univ_two]; ring
    · rfl
    · rfl
  · rfl
  · fin_cases j
    · show 1 - ∑ j, ![r 0, 0, r 1] j = 1 - ∑ j, r j; rw [s, Fin.sum_univ_two]; ring
    · rfl
    · rfl
  · rfl
  · fin_cases j
    · show 1 - ∑ j, ![r 0, r 1, 0] j = 1 - ∑ j, r j; rw [s, Fin.sum_univ_two]; ring
    · rfl
    · rfl

/-- **The faces of a straight simplex are straight.** -/
theorem meanCoord_rad_face (v : Fin 4 → Fin 3 → R) (i : Fin 4) (r : Fin 2 → R) :
    (∀ k, meanCoord v (face i r) k = meanCoord (v ∘ i.succAbove) r k) ∧ rad v (face i r) = rad (v ∘ i.succAbove) r := by
  obtain ⟨h0, h1⟩ := baryCoord_face i r
  have h : ∀ f : Fin 4 → R, ∑ j, baryCoord (face i r) j * f j = ∑ j, baryCoord r j * f (i.succAbove j) := fun f => by
    rw [Fin.sum_univ_succAbove _ i, h0, zero_mul, zero_add]
    exact Finset.sum_congr rfl fun j _ => by rw [h1]
  have hl : ∀ k, meanCoord v (face i r) k = meanCoord (v ∘ i.succAbove) r k := fun k => h fun j => v j k
  exact ⟨hl, by rw [rad, rad, hl, hl, h fun j => v j 0 ^ 2 + v j 1 ^ 2 + v j 2 ^ 2]; rfl⟩

section order

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem baryCoord_nonneg {q : Fin n → R} (hq : q ∈ corner R n) (i : Fin (n + 1)) : 0 ≤ baryCoord q i := by
  refine Fin.cases ?_ (fun j => ?_) i
  · exact sub_nonneg.2 hq.2
  · exact hq.1 j

/-- **The square of the height is positive** at every point of the simplex that is not over a single ideal vertex. -/
theorem rad_pos {v : Fin (n + 1) → Fin 3 → R} {q : Fin n → R} (hq : q ∈ corner R n)
    (h : (∃ i, baryCoord q i ≠ 0 ∧ v i 2 ≠ 0) ∨ ∃ i j, baryCoord q i ≠ 0 ∧ baryCoord q j ≠ 0 ∧ (v i 0 ≠ v j 0 ∨ v i 1 ≠ v j 1)) : 0 < rad v q := by
  rw [rad_eq]
  have hn : ∀ i, 0 ≤ baryCoord q i * (v i 2 ^ 2 + (v i 0 - meanCoord v q 0) ^ 2 + (v i 1 - meanCoord v q 1) ^ 2) := fun i =>
    mul_nonneg (baryCoord_nonneg hq i) (add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _))
  refine Finset.sum_pos' (fun i _ => hn i) ?_
  by_contra hc
  push_neg at hc
  have h0 : ∀ i, baryCoord q i ≠ 0 → v i 2 = 0 ∧ v i 0 = meanCoord v q 0 ∧ v i 1 = meanCoord v q 1 := fun i hi => by
    have hb := lt_of_le_of_ne (baryCoord_nonneg hq i) (Ne.symm hi)
    have h1 : v i 2 ^ 2 + (v i 0 - meanCoord v q 0) ^ 2 + (v i 1 - meanCoord v q 1) ^ 2 ≤ 0 :=
      nonpos_of_mul_nonpos_right (hc i (Finset.mem_univ i)) hb
    have a := sq_nonneg (v i 2)
    have b := sq_nonneg (v i 0 - meanCoord v q 0)
    have c := sq_nonneg (v i 1 - meanCoord v q 1)
    exact ⟨pow_eq_zero_iff two_ne_zero |>.1 (by linarith), sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (by linarith)),
      sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (by linarith))⟩
  rcases h with ⟨i, hi, h⟩ | ⟨i, j, hi, hj, h⟩
  · exact h (h0 i hi).1
  · rcases h with h | h
    · exact h ((h0 i hi).2.1.trans (h0 j hj).2.1.symm)
    · exact h ((h0 i hi).2.2.trans (h0 j hj).2.2.symm)

end order

end QOU.Core.StraightPoint
