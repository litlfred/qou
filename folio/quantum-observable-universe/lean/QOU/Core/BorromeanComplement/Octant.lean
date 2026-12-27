import QOU.Core.BorromeanComplement.Cube
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# The map from the cube to an octant of space

A point `p` of the cube goes to the point `x` of the octant with the signs `ε` that has the direction of the three sides of `p`, and whose
sum of absolute values is the radius of the level `p 0 + p 1 + p 2` (`IsOctant ε p x`). The radius `r` of a level `t` is given by `2 r = t` for `t ≤ 1`, by
`(7 - 3 t) r = 2` for `1 ≤ t ≤ 2` and by `(3 - t) r = 2` for `t ≥ 2` (`IsRadius`). It is strictly increasing, and it is chosen so that the arcs of the
rings, which lie in the levels between `1` and `2`, are straight.

The relation needs no division, so everything holds over an ordered commutative ring. The corner at the level `3` has no image. The point `p` is
determined by `x`, and so are the signs, except that a sign is lost where a side is zero (`IsOctant.eq`). The rings are the images of the three arcs
(`IsOctant.mem_rings`).
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- The number `-1` for `true` and `1` for `false`. -/
def sgn (b : Bool) : R := if b then -1 else 1

variable [IsStrictOrderedRing R]

omit [IsStrictOrderedRing R] in
theorem abs_sgn_mul (b : Bool) (x : R) : |sgn b * x| = |x| := by
  cases b <;> simp [sgn]

theorem sgn_mul_inj {b b' : Bool} {x : R} (hx : x ≠ 0) (h : (sgn b * x : R) = sgn b' * x) : b = b' := by
  have h0 : ∀ y : R, y = -y → y = 0 := fun y e => by linarith
  cases b <;> cases b' <;> simp only [sgn, if_true, Bool.false_eq_true, if_false, one_mul, neg_mul] at h ⊢
  · exact absurd (h0 _ h) hx
  · exact absurd (h0 _ h.symm) hx

/-- The sum of the coordinates. -/
def height (p : Fin 3 → R) : R := p 0 + p 1 + p 2

/-- The sum of the sides. -/
def sides (p : Fin 3 → R) : R := side p 0 + side p 1 + side p 2

theorem height_mem {p : Fin 3 → R} (h : InCube p) : 0 ≤ height p ∧ height p ≤ 3 := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  exact ⟨by rw [height]; linarith, by rw [height]; linarith⟩

/-- Only the two corners at the ends have the height `0` and `3`. -/
theorem eq_of_height {p : Fin 3 → R} (h : InCube p) : (height p = 0 → p = 0) ∧ (height p = 3 → p = 1) := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  constructor <;> intro e <;> rw [height] at e <;> funext i <;> fin_cases i
  · show p 0 = 0; linarith
  · show p 1 = 0; linarith
  · show p 2 = 0; linarith
  · show p 0 = 1; linarith
  · show p 1 = 1; linarith
  · show p 2 = 1; linarith

/-- The sides are not all zero, except at the two ends. -/
theorem sides_pos {p : Fin 3 → R} (h : InCube p) (h0 : height p ≠ 0) (h3 : height p ≠ 3) : 0 < sides p := by
  have a0 := side_nonneg h 0; have a1 := side_nonneg h 1; have a2 := side_nonneg h 2
  refine lt_of_le_of_ne (by rw [sides]; linarith) fun e => ?_
  rw [sides] at e
  have b0 : p 2 * (1 - p 0) = 0 := show side p 0 = 0 by linarith
  have b1 : p 0 * (1 - p 1) = 0 := show side p 1 = 0 by linarith
  have b2 : p 1 * (1 - p 2) = 0 := show side p 2 = 0 by linarith
  rcases mul_eq_zero.1 b0 with c | c
  · have d : p 1 = 0 := by rw [c, sub_zero, mul_one] at b2; exact b2
    have f : p 0 = 0 := by rw [d, sub_zero, mul_one] at b1; exact b1
    exact h0 (by rw [height, c, d, f]; ring)
  · have c' : p 0 = 1 := by linarith
    have d : p 1 = 1 := by rw [c', one_mul] at b1; linarith
    have f : p 2 = 1 := by rw [d, one_mul] at b2; linarith
    exact h3 (by rw [height, c', d, f]; norm_num)

theorem height_side_zero {p : Fin 3 → R} (h : InCube p) (h0 : height p = 0) (i : Fin 3) : side p i = 0 := by
  rw [(eq_of_height h).1 h0, side]; simp

/-! ### The radius -/

/-- `r` is the radius of the level `t`. -/
def IsRadius (t r : R) : Prop := t ≤ 1 ∧ 2 * r = t ∨ (1 ≤ t ∧ t ≤ 2) ∧ (7 - 3 * t) * r = 2 ∨ 2 ≤ t ∧ (3 - t) * r = 2

/-- **The radius is strictly increasing.** -/
theorem IsRadius.lt {s t r r' : R} (h : IsRadius s r) (h' : IsRadius t r') (hst : s < t) (ht : t ≤ 3) : r < r' := by
  -- the denominator of the larger level is smaller
  have key : ∀ {a b x y : R}, 0 ≤ b → b < a → a * x = 2 → b * y = 2 → x < y := by
    intro a b x y hb hab hx hy
    have ha := hb.trans_lt hab
    have hx0 : 0 < x := pos_of_mul_pos_right (hx ▸ two_pos) ha.le
    by_contra hn
    have h1 := mul_le_mul_of_nonneg_left (not_lt.1 hn) hb
    have h2 := mul_lt_mul_of_pos_right hab hx0
    linarith
  have mid : ∀ {t r : R}, (1 ≤ t ∧ t ≤ 2) ∧ (7 - 3 * t) * r = 2 → 1 ≤ 2 * r ∧ r ≤ 2 := by
    rintro t r ⟨⟨h1, h2⟩, h⟩
    have hp : 0 < 7 - 3 * t := by linarith
    have hr : 0 < r := pos_of_mul_pos_right (h ▸ two_pos) hp.le
    constructor
    · have := mul_nonneg (sub_nonneg.2 h1) hr.le; linarith
    · have := mul_nonneg (sub_nonneg.2 h2) hr.le; linarith
  have top : ∀ {t r : R}, t ≤ 3 → 2 ≤ t ∧ (3 - t) * r = 2 → 2 ≤ r := by
    rintro t r h3 ⟨h2, h⟩
    have hr : 0 < r := pos_of_mul_pos_right (h ▸ two_pos) (sub_nonneg.2 h3)
    have := mul_nonneg (sub_nonneg.2 h2) hr.le; linarith
  rcases h with ⟨a, e⟩ | h | h <;> rcases h' with ⟨a', e'⟩ | h' | h'
  · linarith
  · have := mid h'
    rcases a.eq_or_lt with a1 | a1
    · exact key (a := 4) (by linarith [h'.1.2]) (by linarith) (by linarith) h'.2
    · linarith
  · have := top ht h'; linarith
  · linarith [h.1.1]
  · exact key (by linarith [h'.1.2]) (by linarith) h.2 h'.2
  · have h1 := (mid h).2; have h2 := top ht h'
    rcases h.1.2.eq_or_lt with a1 | a1
    · exact key (a := 1) (by linarith) (by linarith) (by have := h.2; rw [a1] at this; linarith) h'.2
    · have := h.2
      have hr : 0 < r := by linarith [(mid h).1]
      have := mul_pos (sub_pos.2 a1) hr
      linarith
  · linarith [h.1]
  · linarith [h.1, h'.1.2]
  · exact key (by linarith) (by linarith) h.2 h'.2

theorem IsRadius.level_eq {s t r : R} (h : IsRadius s r) (h' : IsRadius t r) (hs : s ≤ 3) (ht : t ≤ 3) : s = t := by
  rcases lt_trichotomy s t with g | g | g
  · exact absurd (h.lt h' g ht) (lt_irrefl _)
  · exact g
  · exact absurd (h'.lt h g hs) (lt_irrefl _)

theorem isRadius_zero : IsRadius (0 : R) 0 := .inl ⟨zero_le_one, mul_zero _⟩

theorem IsRadius.pos {t r : R} (h : IsRadius t r) (h0 : 0 < t) (ht : t ≤ 3) : 0 < r := isRadius_zero.lt h h0 ht

theorem IsRadius.ne_three {t r : R} (h : IsRadius t r) : t ≠ 3 := by
  rintro rfl
  rcases h with ⟨h, -⟩ | ⟨⟨-, h⟩, -⟩ | ⟨-, h⟩
  · linarith
  · linarith
  · rw [sub_self, zero_mul] at h; exact two_ne_zero h.symm

/-- The radius of a level is unique. -/
theorem IsRadius.eq {t r r' : R} (h : IsRadius t r) (h' : IsRadius t r') : r = r' := by
  have key : ∀ {a : R}, 0 < a → a * r = 2 → a * r' = 2 → r = r' := fun ha e e' => mul_left_cancel₀ ha.ne' (e.trans e'.symm)
  rcases h with ⟨a, e⟩ | ⟨⟨a, b⟩, e⟩ | ⟨a, e⟩ <;> rcases h' with ⟨a', e'⟩ | ⟨⟨a', b'⟩, e'⟩ | ⟨a', e'⟩
  · linarith
  · obtain rfl : t = 1 := le_antisymm a a'; linarith
  · linarith
  · obtain rfl : t = 1 := le_antisymm a' a; linarith
  · exact key (by linarith) e e'
  · obtain rfl : t = 2 := le_antisymm b a'; linarith
  · linarith
  · obtain rfl : t = 2 := le_antisymm b' a; linarith
  · have : (3 - t) * (r - r') = 0 := by linear_combination e - e'
    rcases mul_eq_zero.1 this with g | g
    · rw [g, zero_mul] at e; exact absurd e.symm two_ne_zero
    · exact sub_eq_zero.1 g

/-! ### The octant -/

/-- **`x` is the image of the point `p` of the cube** in the octant with the signs `ε`. -/
def IsOctant (ε : Fin 3 → Bool) (p x : Fin 3 → R) : Prop :=
  ∃ k r, 0 ≤ k ∧ IsRadius (height p) r ∧ k * sides p = r ∧ ∀ i, x i = sgn (ε i) * (k * side p i)

section

variable {ε ε' : Fin 3 → Bool} {p q x y : Fin 3 → R}

theorem IsOctant.height_ne (h : IsOctant ε p x) : height p ≠ 3 := by
  obtain ⟨k, r, -, h, -⟩ := h
  exact h.ne_three

/-- The absolute values of the coordinates. -/
theorem abs_of_isOctant (hp : InCube p) {k : R} (hk : 0 ≤ k) (hx : ∀ i, x i = sgn (ε i) * (k * side p i)) (i : Fin 3) :
    |x i| = k * side p i := by
  rw [hx, abs_sgn_mul, abs_of_nonneg (mul_nonneg hk (side_nonneg hp i))]

/-- A point of the cube is determined by the absolute values of its image. -/
theorem IsOctant.eq_of_abs (h : IsOctant ε p x) (h' : IsOctant ε' q y) (hp : InCube p) (hq : InCube q) (hxy : ∀ i, |x i| = |y i|) : p = q := by
  have p3 := h.height_ne
  have q3 := h'.height_ne
  obtain ⟨k, r, hk, hr, hs, hx⟩ := h
  obtain ⟨k', r', hk', hr', hs', hy⟩ := h'
  have e : ∀ i, k * side p i = k' * side q i := fun i => by
    rw [← abs_of_isOctant hp hk hx, ← abs_of_isOctant hq hk' hy, hxy]
  have hrr : r = r' := by rw [← hs, ← hs', sides, sides]; linear_combination e 0 + e 1 + e 2
  have ht : height p = height q := (hrr ▸ hr).level_eq hr' (height_mem hp).2 (height_mem hq).2
  by_cases h0 : height p = 0
  · rw [(eq_of_height hp).1 h0, (eq_of_height hq).1 (ht ▸ h0)]
  · have hr0 : 0 < r := hr.pos (lt_of_le_of_ne (height_mem hp).1 (Ne.symm h0)) (height_mem hp).2
    have k0 : 0 < k := pos_of_mul_pos_left (hs ▸ hr0) (sides_pos hp h0 p3).le
    have k0' : 0 < k' := pos_of_mul_pos_left (hs' ▸ hrr ▸ hr0) (sides_pos hq (ht ▸ h0) q3).le
    rcases le_total k k' with hle | hle
    · refine eq_of_side_le hp hq ht fun i => le_of_mul_le_mul_left ?_ k0'
      rw [← e]; exact mul_le_mul_of_nonneg_right hle (side_nonneg hp i)
    · refine (eq_of_side_le hq hp ht.symm fun i => le_of_mul_le_mul_left ?_ k0).symm
      rw [e]; exact mul_le_mul_of_nonneg_right hle (side_nonneg hq i)

theorem side_eq_zero_of_height (hp : InCube p) (h0 : height p = 0) (i : Fin 3) : side p i = 0 := by
  rw [(eq_of_height hp).1 h0, side]; simp

/-- **The octant map is injective**, up to the signs where a side is zero. -/
theorem IsOctant.eq (h : IsOctant ε p x) (h' : IsOctant ε' q x) (hp : InCube p) (hq : InCube q) :
    p = q ∧ ∀ i, side p i ≠ 0 → ε i = ε' i := by
  have hpq := h.eq_of_abs h' hp hq fun _ => rfl
  subst hpq
  refine ⟨rfl, fun i hi => ?_⟩
  have p3 := h.height_ne
  have h0 : height p ≠ 0 := fun e => hi (side_eq_zero_of_height hp e i)
  obtain ⟨k, r, hk, hr, hs, hx⟩ := h
  obtain ⟨k', r', hk', hr', hs', hx'⟩ := h'
  have hS := (sides_pos hp h0 p3)
  have e : k = k' := mul_right_cancel₀ hS.ne' (by rw [hs, hs']; exact hr.eq hr')
  subst e
  have hr0 : 0 < r := hr.pos (lt_of_le_of_ne (height_mem hp).1 (Ne.symm h0)) (height_mem hp).2
  have k0 : 0 < k := pos_of_mul_pos_left (hs ▸ hr0) hS.le
  exact sgn_mul_inj (mul_ne_zero k0.ne' hi) ((hx i).symm.trans (hx' i))

/-- The image is unique, and it does not depend on the signs where a side is zero. -/
theorem IsOctant.unique (h : IsOctant ε p x) (h' : IsOctant ε' p y) (hp : InCube p) (he : ∀ i, side p i ≠ 0 → ε i = ε' i) : x = y := by
  have p3 := h.height_ne
  obtain ⟨k, r, hk, hr, hs, hx⟩ := h
  obtain ⟨k', r', hk', hr', hs', hy⟩ := h'
  funext i
  rw [hx, hy]
  by_cases hi : side p i = 0
  · rw [hi, mul_zero, mul_zero, mul_zero, mul_zero]
  · have h0 : height p ≠ 0 := fun e => hi (side_eq_zero_of_height hp e i)
    rw [he i hi, mul_right_cancel₀ (sides_pos hp h0 p3).ne' ((hs.trans (hr.eq hr')).trans hs'.symm)]

/-- **The Borromean rings**: three rhombi in the coordinate planes, with the half axes `1/2` and `2`. -/
def rings (R : Type*) [CommRing R] [LinearOrder R] : Set (Fin 3 → R) := {x | ∃ i, x i = 0 ∧ 4 * |x (i + 1)| + |x (i + 2)| = 2}

/-- **The rings are the images of the three arcs.** -/
theorem IsOctant.mem_rings (h : IsOctant ε p x) (hp : InCube p) : x ∈ rings R ↔ ∃ i, arc p i = 1 := by
  have p3 := h.height_ne
  obtain ⟨k, r, hk, hr, hs, hx⟩ := h
  have habs := abs_of_isOctant hp hk hx
  refine exists_congr fun i => ?_
  -- the coordinates in the order `i`, `i + 1`, `i + 2`
  have e1 : i + 1 + 2 = i := by fin_cases i <;> rfl
  have e2 : i + 2 + 2 = i + 1 := by fin_cases i <;> rfl
  have hh : height p = p i + p (i + 1) + p (i + 2) := by
    fin_cases i
    · rfl
    · show _ = p 1 + p 2 + p 0; rw [height]; ring
    · show _ = p 2 + p 0 + p 1; rw [height]; ring
  have hS : sides p = side p i + side p (i + 1) + side p (i + 2) := by
    fin_cases i
    · rfl
    · show _ = side p 1 + side p 2 + side p 0; rw [sides]; ring
    · show _ = side p 2 + side p 0 + side p 1; rw [sides]; ring
  rw [arc_eq_one hp i, ← abs_eq_zero, habs, habs, habs]
  have hx0 := hp i; have hy0 := hp (i + 1); have hz0 := hp (i + 2)
  rw [hS] at hs
  rw [hh] at hr p3
  simp only [side, e1, e2] at hs ⊢
  generalize p i = X at *
  generalize p (i + 1) = Y at *
  generalize p (i + 2) = Z at *
  constructor
  · rintro ⟨h0, h2⟩
    have hk0 : k ≠ 0 := by rintro rfl; simp at h2
    have hZ : Z * (1 - X) = 0 := (mul_eq_zero.1 h0).resolve_left hk0
    rcases mul_eq_zero.1 hZ with rfl | hX
    · -- the point lies in the plane `Z = 0`
      refine ⟨?_, rfl⟩
      have hr' : k * (X + Y - X * Y) = r := by linear_combination hs
      have h2' : k * (4 * X - 4 * X * Y + Y) = 2 := by linear_combination h2
      rcases hr with ⟨a, e⟩ | ⟨a, e⟩ | ⟨a, e⟩
      · have g : (X + Y) * (4 * X * (1 - Y) + Y) = 4 * (X + Y - X * Y) := by
          refine mul_left_cancel₀ hk0 ?_
          linear_combination (X + Y) * h2' - 4 * hr' - 2 * e
        have a1 := mul_nonneg hx0.1 (sub_nonneg.2 hy0.2)
        have a2 : 0 ≤ (1 - (X + Y + 0)) * (4 * (X * (1 - Y)) + Y) := mul_nonneg (sub_nonneg.2 a) (by linarith [hy0.1])
        have hY : Y = 0 := by linarith [hy0.1]
        subst hY
        have : X * (X - 1) = 0 := mul_left_cancel₀ (four_ne_zero (α := R)) (by linear_combination g)
        rcases mul_eq_zero.1 this with rfl | h
        · simp at h2'
        · exact sub_eq_zero.1 h
      · have g : (1 - X) * (X + Y * (2 - X - Y)) = 0 := by
          refine mul_left_cancel₀ (mul_ne_zero three_ne_zero hk0) ?_
          linear_combination (7 - 3 * (X + Y + 0)) * hr' + e - h2'
        rcases mul_eq_zero.1 g with g | g
        · exact (sub_eq_zero.1 g).symm
        · have a1 := mul_nonneg hy0.1 (show 0 ≤ 2 - X - Y by linarith [a.2])
          have hX : X = 0 := le_antisymm (by linarith) hx0.1
          subst hX
          obtain rfl : Y = 1 := le_antisymm hy0.2 (by linarith [a.1])
          exact absurd (show (1 : R) = 0 by linear_combination g) one_ne_zero
      · linarith [hx0.2, hy0.2]
    · -- the point lies in the plane `X = 1`
      obtain rfl : X = 1 := (sub_eq_zero.1 hX).symm
      refine ⟨rfl, ?_⟩
      have hr' : k * (1 - Y * Z) = r := by linear_combination hs
      have h2' : k * (4 - 3 * Y - Y * Z) = 2 := by linear_combination h2
      have hYZ := mul_nonneg hy0.1 hz0.1
      rcases hr with ⟨a, e⟩ | ⟨a, e⟩ | ⟨a, e⟩
      · linarith [hy0.1, hz0.1]
      · have g : Z * (1 + Y * (1 - (Y + Z))) = 0 := by
          refine mul_left_cancel₀ (mul_ne_zero three_ne_zero hk0) ?_
          linear_combination -(7 - 3 * (1 + Y + Z)) * hr' - e + h2'
        rcases mul_eq_zero.1 g with g | g
        · exact g
        · have := mul_nonneg hy0.1 (show 0 ≤ 1 - (Y + Z) by linarith [a.2])
          linarith
      · have g : 2 * (1 - Y) + Z * ((1 - Y) * (1 + Y) + Y * (1 - Z)) = 0 := by
          refine mul_left_cancel₀ hk0 ?_
          linear_combination -(3 - (1 + Y + Z)) * hr' - e + h2'
        have a1 := mul_nonneg hz0.1 (add_nonneg (mul_nonneg (sub_nonneg.2 hy0.2) (show 0 ≤ 1 + Y by linarith [hy0.1]))
          (mul_nonneg hy0.1 (sub_nonneg.2 hz0.2)))
        have hY : Y = 1 := le_antisymm hy0.2 (by linarith [hy0.2])
        subst hY
        have : Z * (1 - Z) = 0 := by linear_combination g
        rcases mul_eq_zero.1 this with h | h
        · exact h
        · exact absurd (by linarith) p3
  · rintro ⟨rfl, rfl⟩
    have hr' : k = r := by linear_combination hs
    subst hr'
    refine ⟨by ring, ?_⟩
    rcases hr with ⟨a, e⟩ | ⟨a, e⟩ | ⟨a, e⟩
    · obtain rfl : Y = 0 := le_antisymm (by linarith) hy0.1
      linear_combination 2 * e
    · linear_combination e
    · obtain rfl : Y = 1 := le_antisymm hy0.2 (by linarith)
      linear_combination e

end

end QOU.Core.BorromeanComplement
