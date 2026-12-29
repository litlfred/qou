import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The cube of an octant of the Borromean rings

Put the three Borromean rings into the three coordinate planes. The coordinate planes cut the 3-sphere into eight octants.
An octant is a cube `[0, 1]³`: the origin is the corner `0`, infinity is the opposite corner, and the arcs of the rings are the
three disjoint edges `p i = 1`, `p (i + 2) = 0`.

* `side p i = p (i + 2) (1 - p i)` is zero on the plane of the ring `i`, which is the union of two faces of the cube.
* `arc p i = p i (1 - p (i + 2))` is one exactly on the arc `i` (`arc_eq_one`).
* With the products `low p` of the `1 - p i` and `high p` of the `p i`, the sum of `low p`, `high p` and the three `arc p i` is one, and
  `low p * high p` is the product of the `arc p i` (`low_add_high`, `low_mul_high`). These five numbers determine the point off the
  arcs (`arc_solve`).
* `eq_of_side_le`: points with equal sum of the coordinates are equal if all `side`s of one are at least those of the other.
* `eq_of_collapse`: off the arcs, a point is determined by `low p - high p` and the numbers `3 arc p i + 2 min (low p) (high p)`.

All statements hold over linearly ordered commutative rings.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

variable {R : Type*} [CommRing R]

/-- Zero on the plane of the ring `i`. -/
def side (p : Fin 3 → R) (i : Fin 3) : R := p (i + 2) * (1 - p i)

/-- One on the arc of the ring `i`. -/
def arc (p : Fin 3 → R) (i : Fin 3) : R := p i * (1 - p (i + 2))

/-- One at the origin, zero on the three faces at infinity. -/
def low (p : Fin 3 → R) : R := (1 - p 0) * (1 - p 1) * (1 - p 2)

/-- One at infinity, zero on the three faces at the origin. -/
def high (p : Fin 3 → R) : R := p 0 * p 1 * p 2

theorem low_add_high (p : Fin 3 → R) : low p + high p + (arc p 0 + arc p 1 + arc p 2) = 1 := by
  simp only [low, high, arc, Fin.isValue, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
    show (2 : Fin 3) + 2 = 1 from rfl]
  ring

theorem low_mul_high (p : Fin 3 → R) : low p * high p = arc p 0 * arc p 1 * arc p 2 := by
  simp only [low, high, arc, Fin.isValue, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
    show (2 : Fin 3) + 2 = 1 from rfl]
  ring

/-- The same two identities for the sides. -/
theorem low_add_high_side (p : Fin 3 → R) : low p + high p + (side p 0 + side p 1 + side p 2) = 1 := by
  simp only [low, high, side, Fin.isValue, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
    show (2 : Fin 3) + 2 = 1 from rfl]
  ring

theorem low_mul_high_side (p : Fin 3 → R) : low p * high p = side p 0 * side p 1 * side p 2 := by
  simp only [low, high, side, Fin.isValue, show (0 : Fin 3) + 2 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
    show (2 : Fin 3) + 2 = 1 from rfl]
  ring

/-- **The point from its five numbers.** -/
theorem arc_solve (p : Fin 3 → R) (i : Fin 3) :
    p i * (1 - arc p (i + 2)) = arc p i + high p ∧ (1 - p i) * (1 - arc p (i + 2)) = arc p (i + 1) + low p := by
  fin_cases i <;>
    simp only [low, high, arc, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, show (0 : Fin 3) + 2 = 2 from rfl,
      show (1 : Fin 3) + 2 = 0 from rfl, show (2 : Fin 3) + 2 = 1 from rfl, show (0 : Fin 3) + 1 = 1 from rfl,
      show (1 : Fin 3) + 1 = 2 from rfl, show (2 : Fin 3) + 1 = 0 from rfl] <;>
    constructor <;> ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- The points of the cube. -/
def InCube (p : Fin 3 → R) : Prop := ∀ i, 0 ≤ p i ∧ p i ≤ 1

theorem side_nonneg {p : Fin 3 → R} (h : InCube p) (i : Fin 3) : 0 ≤ side p i :=
  mul_nonneg (h _).1 (sub_nonneg.2 (h _).2)

theorem arc_nonneg {p : Fin 3 → R} (h : InCube p) (i : Fin 3) : 0 ≤ arc p i :=
  mul_nonneg (h _).1 (sub_nonneg.2 (h _).2)

theorem low_nonneg {p : Fin 3 → R} (h : InCube p) : 0 ≤ low p :=
  mul_nonneg (mul_nonneg (sub_nonneg.2 (h _).2) (sub_nonneg.2 (h _).2)) (sub_nonneg.2 (h _).2)

theorem high_nonneg {p : Fin 3 → R} (h : InCube p) : 0 ≤ high p :=
  mul_nonneg (mul_nonneg (h _).1 (h _).1) (h _).1

/-- The number `arc p i` is one exactly on the arc `i`. -/
theorem arc_eq_one {p : Fin 3 → R} (h : InCube p) (i : Fin 3) : arc p i = 1 ↔ p i = 1 ∧ p (i + 2) = 0 := by
  constructor
  · intro e
    have h1 := h i
    have h2 := h (i + 2)
    have h3 : 0 ≤ (1 - p i) * (1 - p (i + 2)) := mul_nonneg (by linarith) (by linarith)
    rw [arc] at e
    constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    rw [arc, h1, h2]; ring

/-- **A point of a level is determined by its sides**, and no other point has larger sides. -/
theorem eq_of_side_le {p q : Fin 3 → R} (hp : InCube p) (hq : InCube q) (hs : p 0 + p 1 + p 2 = q 0 + q 1 + q 2)
    (h : ∀ i, side q i ≤ side p i) : p = q := by
  -- a smaller coordinate is followed by a smaller one, or by a one
  have up : ∀ i, p i < q i → p (i + 1) < q (i + 1) ∨ q (i + 1) = 1 := by
    intro i hi
    by_contra hc
    push_neg at hc
    have h1 := h (i + 1)
    have e : i + 1 + 2 = i := by fin_cases i <;> rfl
    rw [side, side, e] at h1
    have h2 : 0 < 1 - q (i + 1) := by have := lt_of_le_of_ne (hq (i + 1)).2 hc.2; linarith
    have h3 : p i * (1 - p (i + 1)) ≤ p i * (1 - q (i + 1)) := mul_le_mul_of_nonneg_left (by linarith [hc.1]) (hp i).1
    have h4 : p i * (1 - q (i + 1)) < q i * (1 - q (i + 1)) := mul_lt_mul_of_pos_right hi h2
    linarith
  -- a larger coordinate comes after a larger one, or after a zero
  have dn : ∀ i, q i < p i → q (i + 2) < p (i + 2) ∨ q (i + 2) = 0 := by
    intro i hi
    by_contra hc
    push_neg at hc
    have h1 := h i
    rw [side, side] at h1
    have h2 : 0 < q (i + 2) := lt_of_le_of_ne (hq (i + 2)).1 (Ne.symm hc.2)
    have h3 : p (i + 2) * (1 - p i) ≤ q (i + 2) * (1 - p i) :=
      mul_le_mul_of_nonneg_right hc.1 (by linarith [(hp i).2])
    have h4 : q (i + 2) * (1 - p i) < q (i + 2) * (1 - q i) := mul_lt_mul_of_pos_left (by linarith) h2
    linarith
  -- so there is no smaller coordinate
  have key : ∀ i, q i ≤ p i := by
    intro i
    by_contra hi
    push_neg at hi
    have a1 : p (i + 1) ≤ q (i + 1) := by
      rcases up i hi with h1 | h1
      · exact h1.le
      · rw [h1]; exact (hp _).2
    have a2 : q (i + 2) < p (i + 2) := by
      have : p i + p (i + 1) + p (i + 2) = q i + q (i + 1) + q (i + 2) := by
        fin_cases i
        · exact hs
        · show p 1 + p 2 + p 0 = q 1 + q 2 + q 0; linarith
        · show p 2 + p 0 + p 1 = q 2 + q 0 + q 1; linarith
      linarith
    have e : i + 2 + 2 = i + 1 := by fin_cases i <;> rfl
    have a3 := dn (i + 2) a2
    rw [e] at a3
    rcases a3 with h1 | h1
    · exact absurd h1 (not_lt.2 a1)
    · rcases up i hi with h2 | h2
      · exact absurd h2 (not_lt.2 (h1 ▸ (hp _).1))
      · rw [h1] at h2; exact zero_ne_one h2
  have k0 := key 0
  have k1 := key 1
  have k2 := key 2
  funext i
  fin_cases i
  · show p 0 = q 0; linarith
  · show p 1 = q 1; linarith
  · show p 2 = q 2; linarith

/-- The common part of the two numbers at the ends. -/
def mid (p : Fin 3 → R) : R := min (low p) (high p)

theorem mid_nonneg {p : Fin 3 → R} (h : InCube p) : 0 ≤ mid p := le_min (low_nonneg h) (high_nonneg h)

/-- The product of the numbers at the ends, from their minimum and their difference. -/
theorem mid_mul (p : Fin 3 → R) : mid p * (mid p + |low p - high p|) = arc p 0 * arc p 1 * arc p 2 := by
  rw [← low_mul_high, mid]
  rcases le_total (low p) (high p) with h | h
  · rw [min_eq_left h, abs_of_nonpos (by linarith)]; ring
  · rw [min_eq_right h, abs_of_nonneg (by linarith)]; ring

/-- **Off the arcs, a point is determined by its image in the bipyramid.** -/
theorem eq_of_collapse {p q : Fin 3 → R} (hp : InCube p) (hq : InCube q) (hd : low p - high p = low q - high q)
    (h : ∀ i, 3 * arc p i + 2 * mid p = 3 * arc q i + 2 * mid q) (ha : ∀ i, arc p i ≠ 1) : p = q := by
  have key : ∀ {p q : Fin 3 → R}, InCube p → InCube q → low p - high p = low q - high q →
      (∀ i, 3 * arc p i + 2 * mid p = 3 * arc q i + 2 * mid q) → mid q ≤ mid p := by
    intro p q hp hq hd h
    by_contra hc
    push_neg at hc
    have h1 : ∀ i, arc q i < arc p i := fun i => by linarith [h i]
    have h2 : arc q 0 * arc q 1 * arc q 2 < arc p 0 * arc p 1 * arc p 2 := by
      have a : arc q 0 * arc q 1 < arc p 0 * arc p 1 := mul_lt_mul'' (h1 0) (h1 1) (arc_nonneg hq _) (arc_nonneg hq _)
      exact mul_lt_mul'' a (h1 2) (mul_nonneg (arc_nonneg hq _) (arc_nonneg hq _)) (arc_nonneg hq _)
    rw [← mid_mul, ← mid_mul, hd] at h2
    have h3 : mid p * (mid p + |low q - high q|) ≤ mid q * (mid q + |low q - high q|) :=
      mul_le_mul hc.le (by linarith) (add_nonneg (mid_nonneg hp) (abs_nonneg _)) (mid_nonneg hq)
    linarith
  have hm : mid p = mid q := le_antisymm (key hq hp hd.symm fun i => (h i).symm) (key hp hq hd h)
  have hw : ∀ i, arc p i = arc q i := fun i => by have := h i; rw [hm] at this; linarith
  have hv : high p = high q := by
    have h1 := low_add_high p
    have h2 := low_add_high q
    rw [hw, hw, hw] at h1
    linarith
  funext i
  have h1 := (arc_solve p i).1
  have h2 := (arc_solve q i).1
  rw [hw, hw, hv] at h1
  have h3 : (p i - q i) * (1 - arc q (i + 2)) = 0 := by linear_combination h1 - h2
  rcases mul_eq_zero.1 h3 with h4 | h4
  · linarith
  · exact absurd (by rw [hw]; linarith) (ha (i + 2))

end QOU.Core.BorromeanComplement
