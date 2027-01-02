/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Star.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# No bond rule ignores the nucleons in between (bean qou-6ldx)

Four strands with spin zero in total have two ways. A bond is a line in this plane. If the values of two bonds that share a strand
do not depend on the other strands, the three lines of the bonds `12`, `23`, `13` have the same overlap `C` in pairs, and neighbours fix `C (q + p)² = 1`.

* `gram_zero`: three vectors with two components have Gram determinant zero.
* `overlap_ge`: three unit vectors with two components and equal overlaps `C ≠ 1` in pairs have `1 ≤ 4 C`.
* `q_eq_p`: so `q = p`, which with `q p = 1` and `q > 0` is `q = 1` (`q_eq_one`).
* `cup_cup`: in the plane, `U₁ U₂ U₁ = U₁` and `U₂ U₁ U₂ = U₂`, which gives the overlap of neighbours.
-/

namespace QOU.Nuclear.SpectatorFreeBond

/-- The product of two vectors with two components. -/
def dot {S : Type*} [CommRing S] [StarRing S] (u v : S × S) : S := star u.1 * v.1 + star u.2 * v.2

theorem gram_zero {S : Type*} [CommRing S] [StarRing S] (u v w : S × S) :
    dot u u * dot v v * dot w w + dot u v * dot v w * dot w u + dot v u * dot w v * dot u w -
      dot u v * dot v u * dot w w - dot v w * dot w v * dot u u - dot w u * dot u w * dot v v = 0 := by
  unfold dot; ring

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Here `x` and `y` are the real and imaginary parts of the product of the three overlaps. -/
theorem overlap_ge {C x y : R} (hG : 1 + 2 * x - 3 * C = 0) (hn : x ^ 2 + y ^ 2 = C ^ 3) (hC : C ≠ 1) : 1 ≤ 4 * C := by
  have h : 0 ≤ (C - 1) ^ 2 * (4 * C - 1) := by
    have e : (C - 1) ^ 2 * (4 * C - 1) = 4 * y ^ 2 := by
      linear_combination (-4 : R) * hn + (2 * x - 1 + 3 * C) * hG
    rw [e]; positivity
  have hp : 0 < (C - 1) ^ 2 := by
    have := sub_ne_zero.mpr hC
    positivity
  linarith [nonneg_of_mul_nonneg_right h hp]

theorem q_eq_p {q p C : R} (h : q * p = 1) (hC : C * (q + p) ^ 2 = 1) (h4 : 1 ≤ 4 * C) : q = p := by
  have h1 : (q + p) ^ 2 ≤ 4 := by nlinarith [mul_le_mul_of_nonneg_right h4 (sq_nonneg (q + p))]
  have h2 : (q - p) ^ 2 ≤ 0 := by nlinarith
  exact sub_eq_zero.mp (pow_eq_zero_iff (two_ne_zero)|>.mp (le_antisymm h2 (sq_nonneg _)))

/-- **No such rule for `q ≠ 1`.** -/
theorem q_eq_one {q p C x y : R} (hq : 0 < q) (h : q * p = 1) (hC : C * (q + p) ^ 2 = 1) (hG : 1 + 2 * x - 3 * C = 0)
    (hn : x ^ 2 + y ^ 2 = C ^ 3) : q = 1 := by
  have hC1 : C ≠ 1 := by
    rintro rfl
    nlinarith [sq_nonneg (q - p)]
  have e := q_eq_p h hC (overlap_ge hG hn hC1)
  subst e
  nlinarith

/-- `U₁` and `U₂` on the two ways, as in `OppositeCrossings`. -/
def cup (t : R) (k : Fin 2) (f : Fin 2 → R) : Fin 2 → R := fun i =>
  if i = k then (if k = 0 then t * f 0 + f 1 else f 0 + t * f 1) else 0

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem cup_cup (t : R) (f : Fin 2 → R) : cup t 0 (cup t 1 (cup t 0 f)) = cup t 0 f ∧ cup t 1 (cup t 0 (cup t 1 f)) = cup t 1 f := by
  constructor <;> funext i <;> fin_cases i <;> simp [cup]

end QOU.Nuclear.SpectatorFreeBond
