import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.Order.Ring.Basic

/-!
# Where the weak-vertex cell stays below `3/4`

Bean `qou-sbgk`. The cell `R(q)` of a braid word is a quotient `num/den` of integer polynomials in
`q`. `WeakVertexElectronTraces` derives the three quotients from the traces; here is where each one
is at most `3/4`. The value `x` of the cell enters by `x · den = num`, so everything holds in a
strictly ordered commutative ring.

| Word | `R ≤ 3/4` exactly when | Theorem |
|---|---|---|
| `V³` | `1/2 < q ≤ b` or `q ≥ 1`, for `q > 0`, `q ≠ 1/2` | `v3_le_iff`, `v3_gt_of_lt_half` |
| clasp `V³σ₂²` | `q ≥ 1 + a`, for `q > 1` | `clasp_le_iff` |
| Hopf loop `V³J` | `q ≥ 1 + a'`, for `q > 1` | `loop_le_iff` |

`b`, `a`, `a'` are roots of explicit integer polynomials: `b` is between 0.680768 and 0.680769,
`1 + a` between 1.255613 and 1.255614, and `1 + a'` between 1.537067 and 1.537068. So just above
`q = 1` both coupled words exceed `3/4`; `clasp_gt_at` and `loop_gt_at` are the instances
`q = 11/10`. At `q = 1` all three cells are `3/4` (`v3_at_one`, `clasp_at_one`, `loop_at_one`).

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.WeakVertexCellRange

/-! ## 1. The three cells -/

section Defs
variable {R : Type*} [CommRing R]

/-- Numerator of the cell of `V³`. -/
def v3Num (q : R) : R := -((q + 1) * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4
    - 3 * q ^ 2 + 1))
/-- Denominator of the cell of `V³`. -/
def v3Den (q : R) : R := q ^ 3 * (2 * q - 1) * (q ^ 2 + 1) ^ 3
/-- Numerator of the cell of the clasp `V³σ₂²`. -/
def claspNum (q : R) : R := -((q + 1) * (q ^ 16 - 3 * q ^ 14 + 2 * q ^ 12 + q ^ 10 - 13 * q ^ 8
    + 13 * q ^ 6 - 11 * q ^ 4 + 5 * q ^ 2 - 1))
/-- Denominator of the cell of the clasp. -/
def claspDen (q : R) : R := q ^ 3 * (2 * q - 1) * (q ^ 2 + 1) ^ 4
/-- Numerator of the cell of the Hopf loop `V³J`. -/
def loopNum (q : R) : R := -((q + 1) * (q ^ 16 - q ^ 14 - 4 * q ^ 12 + 3 * q ^ 10 - 9 * q ^ 8
    + 8 * q ^ 6 - 7 * q ^ 4 + 4 * q ^ 2 - 1))
/-- Denominator of the cell of the Hopf loop. -/
def loopDen (q : R) : R := q * (2 * q - 1) * (q ^ 2 + 1) ^ 4

end Defs

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem v3_at_one {x : K} (hx : x * v3Den 1 = v3Num 1) : 4 * x = 3 := by
  norm_num [v3Den, v3Num] at hx; linarith

theorem clasp_at_one {x : K} (hx : x * claspDen 1 = claspNum 1) : 4 * x = 3 := by
  norm_num [claspDen, claspNum] at hx; linarith

theorem loop_at_one {x : K} (hx : x * loopDen 1 = loopNum 1) : 4 * x = 3 := by
  norm_num [loopDen, loopNum] at hx; linarith

/-- With a positive denominator, `x ≤ 3/4` is the sign of `3·den − 4·num`. -/
theorem le_iff_of_den_pos {x d N : K} (hd : 0 < d) (h : x * d = N) :
    4 * x ≤ 3 ↔ 0 ≤ 3 * d - 4 * N := by
  have e : 3 * d - 4 * N = d * (3 - 4 * x) := by rw [← h]; ring
  rw [e, mul_nonneg_iff_of_pos_left hd, sub_nonneg]

/-! ## 2. The two coupled words -/

/-- `(3·den − 4·num)/t` for the clasp, `t = q − 1`, made homogeneous with `D`. -/
def claspH (D t : K) : K :=
  4 * t ^ 16 + 72 * D * t ^ 15 + 596 * D ^ 2 * t ^ 14 + 3008 * D ^ 3 * t ^ 13
      + 10340 * D ^ 4 * t ^ 12 + 25598 * D ^ 5 * t ^ 11 + 47021 * D ^ 6 * t ^ 10
      + 65027 * D ^ 7 * t ^ 9 + 67987 * D ^ 8 * t ^ 8 + 53523 * D ^ 9 * t ^ 7
      + 31256 * D ^ 10 * t ^ 6 + 12936 * D ^ 11 * t ^ 5 + 3220 * D ^ 12 * t ^ 4
      + 96 * D ^ 13 * t ^ 3 - 232 * D ^ 14 * t ^ 2 - 80 * D ^ 15 * t - 8 * D ^ 16

/-- The part of `claspH` above degree `2`, divided by `t^2`. -/
def claspTop (D t : K) : K :=
  4 * t ^ 14 + 72 * D * t ^ 13 + 596 * D ^ 2 * t ^ 12 + 3008 * D ^ 3 * t ^ 11
      + 10340 * D ^ 4 * t ^ 10 + 25598 * D ^ 5 * t ^ 9 + 47021 * D ^ 6 * t ^ 8
      + 65027 * D ^ 7 * t ^ 7 + 67987 * D ^ 8 * t ^ 6 + 53523 * D ^ 9 * t ^ 5
      + 31256 * D ^ 10 * t ^ 4 + 12936 * D ^ 11 * t ^ 3 + 3220 * D ^ 12 * t ^ 2 + 96 * D ^ 13 * t

theorem claspTop_mono {D s t : K} (hD : 0 < D) (hs : 0 < s) (h : s < t) : claspTop D s ≤ claspTop D t := by
  unfold claspTop
  have ht : 0 < t := hs.trans h
  gcongr

/-- `claspH D t / t^2` increases with `t`. -/
theorem claspH_lt {D s t : K} (hD : 0 < D) (hs : 0 < s) (h : s < t) :
    t ^ 2 * claspH D s < s ^ 2 * claspH D t := by
  have ht : 0 < t := hs.trans h
  have m := claspTop_mono hD hs h
  have key : s ^ 2 * claspH D t - t ^ 2 * claspH D s = s ^ 2 * t ^ 2 * (claspTop D t - claspTop D s)
      + (8 * D ^ 16 * (s ^ 0 * t ^ 0 * (t ^ 2 - s ^ 2)) + 80 * D ^ 15 * (s ^ 1 * t ^ 1 * (t ^ 1
          - s ^ 1))) := by
    unfold claspH claspTop; ring

  have h0 : 0 < t ^ 2 - s ^ 2 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h1 : 0 < t ^ 1 - s ^ 1 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h' : 0 ≤ claspTop D t - claspTop D s := sub_nonneg.2 m
  have : 0 < s ^ 2 * claspH D t - t ^ 2 * claspH D s := by rw [key]; positivity
  linarith

theorem claspH_nonneg_iff {D a t : K} (hD : 0 < D) (ha : 0 < a) (h0 : claspH D a = 0) (ht : 0 < t) :
    0 ≤ claspH D t ↔ a ≤ t := by
  constructor
  · intro h
    by_contra hn
    have := claspH_lt hD ht (not_le.1 hn)
    rw [h0, mul_zero] at this
    exact absurd (mul_nonneg (by positivity) h) (not_le.2 this)
  · intro h
    rcases h.eq_or_lt with rfl | h
    · exact h0.ge
    · have := claspH_lt hD ha h
      rw [h0, mul_zero] at this
      exact (pos_of_mul_pos_right this (by positivity)).le

/-- The root is between `1.255613` and `1.255614` (as `q = 1 + a`). -/
theorem claspH_root_bracket {a : K} (ha : 0 < a) (h0 : claspH 1 a = 0) :
    255613 < 10 ^ 6 * a ∧ 10 ^ 6 * a < 255614 := by
  have hs : claspH (10 ^ 6) (10 ^ 6 * a) = 0 := by
    have : claspH (10 ^ 6) (10 ^ 6 * a) = (10 ^ 6) ^ 16 * claspH 1 a := by unfold claspH; ring
    rw [this, h0, mul_zero]
  have hD : (0 : K) < 10 ^ 6 := by positivity
  have hpos : 0 < 10 ^ 6 * a := by positivity
  constructor
  · by_contra hn
    have := (claspH_nonneg_iff hD hpos hs (t := 255613) (by norm_num)).2 (not_lt.1 hn)
    unfold claspH at this
    norm_num at this
  · by_contra hn
    have h2 : 0 < claspH (10 ^ 6 : K) 255614 := by unfold claspH; norm_num
    rcases (not_lt.1 hn).eq_or_lt with e | e
    · rw [e, hs] at h2; exact lt_irrefl _ h2
    · have := (not_congr (claspH_nonneg_iff hD hpos hs (t := 255614) (by norm_num))).2 (not_le.2 e)
      exact this h2.le

/-- `(3·den − 4·num)/t` for the Hopf loop, `t = q − 1`, made homogeneous with `D`. -/
def loopH (D t : K) : K :=
  4 * t ^ 16 + 72 * D * t ^ 15 + 604 * D ^ 2 * t ^ 14 + 3136 * D ^ 3 * t ^ 13
      + 11268 * D ^ 4 * t ^ 12 + 29624 * D ^ 5 * t ^ 11 + 58632 * D ^ 6 * t ^ 10
      + 88326 * D ^ 7 * t ^ 9 + 100813 * D ^ 8 * t ^ 8 + 84883 * D ^ 9 * t ^ 7
      + 48596 * D ^ 10 * t ^ 6 + 13184 * D ^ 11 * t ^ 5 - 5784 * D ^ 12 * t ^ 4
      - 8552 * D ^ 13 * t ^ 3 - 4632 * D ^ 14 * t ^ 2 - 1344 * D ^ 15 * t - 168 * D ^ 16

/-- The part of `loopH` above degree `4`, divided by `t^4`. -/
def loopTop (D t : K) : K :=
  4 * t ^ 12 + 72 * D * t ^ 11 + 604 * D ^ 2 * t ^ 10 + 3136 * D ^ 3 * t ^ 9
      + 11268 * D ^ 4 * t ^ 8 + 29624 * D ^ 5 * t ^ 7 + 58632 * D ^ 6 * t ^ 6
      + 88326 * D ^ 7 * t ^ 5 + 100813 * D ^ 8 * t ^ 4 + 84883 * D ^ 9 * t ^ 3
      + 48596 * D ^ 10 * t ^ 2 + 13184 * D ^ 11 * t

theorem loopTop_mono {D s t : K} (hD : 0 < D) (hs : 0 < s) (h : s < t) : loopTop D s ≤ loopTop D t := by
  unfold loopTop
  have ht : 0 < t := hs.trans h
  gcongr

/-- `loopH D t / t^4` increases with `t`. -/
theorem loopH_lt {D s t : K} (hD : 0 < D) (hs : 0 < s) (h : s < t) :
    t ^ 4 * loopH D s < s ^ 4 * loopH D t := by
  have ht : 0 < t := hs.trans h
  have m := loopTop_mono hD hs h
  have key : s ^ 4 * loopH D t - t ^ 4 * loopH D s = s ^ 4 * t ^ 4 * (loopTop D t - loopTop D s)
      + (168 * D ^ 16 * (s ^ 0 * t ^ 0 * (t ^ 4 - s ^ 4))
          + 1344 * D ^ 15 * (s ^ 1 * t ^ 1 * (t ^ 3 - s ^ 3))
          + 4632 * D ^ 14 * (s ^ 2 * t ^ 2 * (t ^ 2 - s ^ 2))
          + 8552 * D ^ 13 * (s ^ 3 * t ^ 3 * (t ^ 1 - s ^ 1))) := by
    unfold loopH loopTop; ring

  have h0 : 0 < t ^ 4 - s ^ 4 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h1 : 0 < t ^ 3 - s ^ 3 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h2 : 0 < t ^ 2 - s ^ 2 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h3 : 0 < t ^ 1 - s ^ 1 := sub_pos.2 (pow_lt_pow_left₀ h hs.le (by norm_num))

  have h' : 0 ≤ loopTop D t - loopTop D s := sub_nonneg.2 m
  have : 0 < s ^ 4 * loopH D t - t ^ 4 * loopH D s := by rw [key]; positivity
  linarith

theorem loopH_nonneg_iff {D a t : K} (hD : 0 < D) (ha : 0 < a) (h0 : loopH D a = 0) (ht : 0 < t) :
    0 ≤ loopH D t ↔ a ≤ t := by
  constructor
  · intro h
    by_contra hn
    have := loopH_lt hD ht (not_le.1 hn)
    rw [h0, mul_zero] at this
    exact absurd (mul_nonneg (by positivity) h) (not_le.2 this)
  · intro h
    rcases h.eq_or_lt with rfl | h
    · exact h0.ge
    · have := loopH_lt hD ha h
      rw [h0, mul_zero] at this
      exact (pos_of_mul_pos_right this (by positivity)).le

/-- The root is between `1.537067` and `1.537068` (as `q = 1 + a`). -/
theorem loopH_root_bracket {a : K} (ha : 0 < a) (h0 : loopH 1 a = 0) :
    537067 < 10 ^ 6 * a ∧ 10 ^ 6 * a < 537068 := by
  have hs : loopH (10 ^ 6) (10 ^ 6 * a) = 0 := by
    have : loopH (10 ^ 6) (10 ^ 6 * a) = (10 ^ 6) ^ 16 * loopH 1 a := by unfold loopH; ring
    rw [this, h0, mul_zero]
  have hD : (0 : K) < 10 ^ 6 := by positivity
  have hpos : 0 < 10 ^ 6 * a := by positivity
  constructor
  · by_contra hn
    have := (loopH_nonneg_iff hD hpos hs (t := 537067) (by norm_num)).2 (not_lt.1 hn)
    unfold loopH at this
    norm_num at this
  · by_contra hn
    have h2 : 0 < loopH (10 ^ 6 : K) 537068 := by unfold loopH; norm_num
    rcases (not_lt.1 hn).eq_or_lt with e | e
    · rw [e, hs] at h2; exact lt_irrefl _ h2
    · have := (not_congr (loopH_nonneg_iff hD hpos hs (t := 537068) (by norm_num))).2 (not_le.2 e)
      exact this h2.le

theorem claspDen_pos {q : K} (h1 : 1 ≤ q) : 0 < claspDen q := by
  have h2 : 0 < 2 * q - 1 := by linarith
  have h0 : 0 < q := by linarith
  unfold claspDen; positivity

theorem clasp_factor (q : K) : 3 * claspDen q - 4 * claspNum q = (q - 1) * claspH 1 (q - 1) := by
  unfold claspDen claspNum claspH; ring

/-- **The cell of the clasp is at most `3/4` exactly from the root on**, for `q > 1`. -/
theorem clasp_le_iff {q a x : K} (h1 : 1 < q) (hx : x * claspDen q = claspNum q) (ha : 0 < a)
    (h0 : claspH 1 a = 0) : 4 * x ≤ 3 ↔ 1 + a ≤ q := by
  have hq : 0 < q - 1 := sub_pos.2 h1
  rw [le_iff_of_den_pos (claspDen_pos h1.le) hx, clasp_factor, mul_nonneg_iff_of_pos_left hq,
    claspH_nonneg_iff one_pos ha h0 hq, le_sub_iff_add_le, add_comm]

/-- **At `q = 11/10` the cell of the clasp exceeds `3/4`.** -/
theorem clasp_gt_at {q x : K} (hq : 10 * q = 11) (hx : x * claspDen q = claspNum q) : 3 < 4 * x := by
  have h1 : 1 ≤ q := by linarith
  have e : (10 : K) ^ 16 * claspH 1 (q - 1) = claspH 10 (10 * q - 10) := by unfold claspH; ring
  have hn : claspH 1 (q - 1) < 0 := by
    have : (10 : K) ^ 16 * claspH 1 (q - 1) < 0 := by
      rw [e, hq]; unfold claspH; norm_num
    exact neg_of_mul_neg_right this (by positivity)
  rw [← not_le, le_iff_of_den_pos (claspDen_pos h1) hx, clasp_factor, not_le]
  exact mul_neg_of_pos_of_neg (by linarith) hn

theorem loopDen_pos {q : K} (h1 : 1 ≤ q) : 0 < loopDen q := by
  have h2 : 0 < 2 * q - 1 := by linarith
  have h0 : 0 < q := by linarith
  unfold loopDen; positivity

theorem loop_factor (q : K) : 3 * loopDen q - 4 * loopNum q = (q - 1) * loopH 1 (q - 1) := by
  unfold loopDen loopNum loopH; ring

/-- **The cell of the Hopf loop is at most `3/4` exactly from the root on**, for `q > 1`. -/
theorem loop_le_iff {q a x : K} (h1 : 1 < q) (hx : x * loopDen q = loopNum q) (ha : 0 < a)
    (h0 : loopH 1 a = 0) : 4 * x ≤ 3 ↔ 1 + a ≤ q := by
  have hq : 0 < q - 1 := sub_pos.2 h1
  rw [le_iff_of_den_pos (loopDen_pos h1.le) hx, loop_factor, mul_nonneg_iff_of_pos_left hq,
    loopH_nonneg_iff one_pos ha h0 hq, le_sub_iff_add_le, add_comm]

/-- **At `q = 11/10` the cell of the Hopf loop exceeds `3/4`.** -/
theorem loop_gt_at {q x : K} (hq : 10 * q = 11) (hx : x * loopDen q = loopNum q) : 3 < 4 * x := by
  have h1 : 1 ≤ q := by linarith
  have e : (10 : K) ^ 16 * loopH 1 (q - 1) = loopH 10 (10 * q - 10) := by unfold loopH; ring
  have hn : loopH 1 (q - 1) < 0 := by
    have : (10 : K) ^ 16 * loopH 1 (q - 1) < 0 := by
      rw [e, hq]; unfold loopH; norm_num
    exact neg_of_mul_neg_right this (by positivity)
  rw [← not_le, le_iff_of_den_pos (loopDen_pos h1) hx, loop_factor, not_le]
  exact mul_neg_of_pos_of_neg (by linarith) hn

/-! ## 3. `V³` alone -/

/-- `(3·den − 4·num)/(q − 1)` for `V³`, made homogeneous with `D`. -/
def v3N (D t : K) : K :=
  4 * t ^ 12 + 8 * D * t ^ 11 - 4 * D ^ 2 * t ^ 10 - 10 * D ^ 3 * t ^ 9 - 1 * D ^ 4 * t ^ 8
      + 29 * D ^ 5 * t ^ 7 - 2 * D ^ 7 * t ^ 5 + 1 * D ^ 8 * t ^ 4 + 19 * D ^ 9 * t ^ 3
      + 4 * D ^ 10 * t ^ 2 - 8 * D ^ 11 * t - 4 * D ^ 12

theorem v3_factor (q : K) : 3 * v3Den q - 4 * v3Num q = (q - 1) * v3N 1 q := by
  unfold v3Den v3Num v3N; ring

theorem v3N_pos_of_one_le {q : K} (h : 1 ≤ q) : 0 < v3N 1 q := by
  obtain ⟨t, ht, rfl⟩ : ∃ t : K, 0 ≤ t ∧ q = 1 + t := ⟨q - 1, sub_nonneg.2 h, by ring⟩
  have : v3N 1 (1 + t) = 4 * t ^ 12 + 56 * t ^ 11 + 348 * t ^ 10 + 1270 * t ^ 9 + 3029 * t ^ 8
      + 4989 * t ^ 7 + 5887 * t ^ 6 + 5147 * t ^ 5 + 3456 * t ^ 4 + 1842 * t ^ 3 + 792 * t ^ 2
      + 252 * t ^ 1 + 36 := by
    unfold v3N; ring
  rw [this]; positivity

theorem mono_a {E X Y : K} (hY : 0 ≤ Y) (h : Y ≤ X) (hX : X ≤ E) :
    3 * E * Y ^ 2 - 2 * Y ^ 3 ≤ 3 * E * X ^ 2 - 2 * X ^ 3 := by
  have h0 : 0 ≤ X := hY.trans h
  have e : 3 * E * X ^ 2 - 2 * X ^ 3 - (3 * E * Y ^ 2 - 2 * Y ^ 3) =
      (X - Y) * (3 * (E - X) * (X + Y) + (X - Y) * (X + 2 * Y)) := by ring
  have h1 := sub_nonneg.2 h
  have h2 := sub_nonneg.2 hX
  have h3 := h0.trans hX
  have : 0 ≤ 3 * E * X ^ 2 - 2 * X ^ 3 - (3 * E * Y ^ 2 - 2 * Y ^ 3) := by rw [e]; positivity
  linarith

theorem mono_b {E X Y : K} (hY : 0 ≤ Y) (h : Y ≤ X) (hX : X ≤ E) :
    4 * E * Y ^ 3 - 3 * Y ^ 4 ≤ 4 * E * X ^ 3 - 3 * X ^ 4 := by
  have h0 : 0 ≤ X := hY.trans h
  have e : 4 * E * X ^ 3 - 3 * X ^ 4 - (4 * E * Y ^ 3 - 3 * Y ^ 4) =
      (X - Y) * (4 * (E - X) * (X ^ 2 + X * Y + Y ^ 2)
        + (X - Y) * (X ^ 2 + 2 * X * Y + 3 * Y ^ 2)) := by ring
  have h1 := sub_nonneg.2 h
  have h2 := sub_nonneg.2 hX
  have h3 := h0.trans hX
  have : 0 ≤ 4 * E * X ^ 3 - 3 * X ^ 4 - (4 * E * Y ^ 3 - 3 * Y ^ 4) := by rw [e]; positivity
  linarith

theorem mono_c {E X Y : K} (h : Y ≤ X) (hX : X ≤ E) : Y * (2 * E - Y) ≤ X * (2 * E - X) := by
  have : 0 ≤ (X - Y) * ((E - X) + (E - Y)) :=
    mul_nonneg (sub_nonneg.2 h) (add_nonneg (sub_nonneg.2 hX) (sub_nonneg.2 (h.trans hX)))
  linarith [show (X - Y) * ((E - X) + (E - Y)) = X * (2 * E - X) - Y * (2 * E - Y) by ring]

/-- `v3N D t / t` increases with `t` on `0 < t ≤ D`. -/
theorem v3N_lt {D s t : K} (hs : 0 < s) (h : s < t) (hD : t ≤ D) :
    t * v3N D s < s * v3N D t := by
  have ht : 0 < t := hs.trans h
  have hD0 : 0 < D := ht.trans_le hD
  have p (k : ℕ) : s ^ k ≤ t ^ k := pow_le_pow_left₀ hs.le h.le k
  have pD (k : ℕ) : t ^ k ≤ D ^ k := pow_le_pow_left₀ ht.le hD k
  have a := mono_a (by positivity) (p 3) (pD 3)
  have b := mono_b (by positivity) (p 2) (pD 2)
  have c : s ^ 5 * (s * (2 * D - s)) ≤ t ^ 5 * (t * (2 * D - t)) :=
    mul_le_mul (p 5) (mono_c h.le hD) (mul_nonneg hs.le (by linarith)) (by positivity)
  have d := mono_c (p 2) (pD 2)
  have key : 3 * (s * v3N D t - t * v3N D s) = s * t * (12 * (t ^ 11 - s ^ 11) + 24 * D * (t ^ 10
      - s ^ 10)
      + 6 * D ^ 2 * (3 * D ^ 3 * (t ^ 3) ^ 2 - 2 * (t ^ 3) ^ 3 - (3 * D ^ 3 * (s ^ 3) ^ 2
          - 2 * (s ^ 3) ^ 3))
      + 10 * D ^ 3 * (4 * D ^ 2 * (t ^ 2) ^ 3 - 3 * (t ^ 2) ^ 4 - (4 * D ^ 2 * (s ^ 2) ^ 3
          - 3 * (s ^ 2) ^ 4))
      + 3 * D ^ 4 * (t ^ 5 * (t * (2 * D - t)) - s ^ 5 * (s * (2 * D - s)))
      + 23 * D ^ 5 * (t ^ 6 - s ^ 6)
      + 6 * D ^ 7 * (t ^ 2 * (2 * D ^ 2 - t ^ 2) - s ^ 2 * (2 * D ^ 2 - s ^ 2))
      + 3 * D ^ 8 * (t ^ 3 - s ^ 3) + 45 * D ^ 9 * (t ^ 2 - s ^ 2) + 12 * D ^ 10 * (t - s))
      + 12 * D ^ 12 * (t - s) := by
    unfold v3N; ring
  have hst := sub_pos.2 h
  have q11 := sub_nonneg.2 (p 11)
  have q10 := sub_nonneg.2 (p 10)
  have q6 := sub_nonneg.2 (p 6)
  have q3 := sub_nonneg.2 (p 3)
  have q2 := sub_nonneg.2 (p 2)
  rw [← sub_nonneg] at a b c d
  have : 0 < 3 * (s * v3N D t - t * v3N D s) := by rw [key]; positivity
  linarith

theorem v3N_nonneg_iff {D b t : K} (hb : 0 < b) (hbD : b ≤ D) (h0 : v3N D b = 0) (ht : 0 < t)
    (htD : t ≤ D) : 0 ≤ v3N D t ↔ b ≤ t := by
  constructor
  · intro h
    by_contra hn
    have := v3N_lt ht (not_le.1 hn) hbD
    rw [h0, mul_zero] at this
    exact absurd (mul_nonneg hb.le h) (not_le.2 this)
  · intro h
    rcases h.eq_or_lt with rfl | h
    · exact h0.ge
    · have := v3N_lt hb h htD
      rw [h0, mul_zero] at this
      exact (pos_of_mul_pos_right this hb.le).le

/-- The root `b` is between `0.680768` and `0.680769`. -/
theorem v3N_root_bracket {b : K} (hb : 0 < b) (hb1 : b ≤ 1) (h0 : v3N 1 b = 0) :
    680768 < 10 ^ 6 * b ∧ 10 ^ 6 * b < 680769 := by
  have hs : v3N (10 ^ 6) (10 ^ 6 * b) = 0 := by
    have : v3N (10 ^ 6) (10 ^ 6 * b) = (10 ^ 6) ^ 12 * v3N 1 b := by unfold v3N; ring
    rw [this, h0, mul_zero]
  have hpos : 0 < 10 ^ 6 * b := by positivity
  have hD : 10 ^ 6 * b ≤ 10 ^ 6 := by linarith
  constructor
  · by_contra hn
    have := (v3N_nonneg_iff hpos hD hs (t := 680768) (by norm_num) (by norm_num)).2 (not_lt.1 hn)
    unfold v3N at this
    norm_num at this
  · by_contra hn
    have h2 : 0 < v3N (10 ^ 6 : K) 680769 := by unfold v3N; norm_num
    rcases (not_lt.1 hn).eq_or_lt with e | e
    · rw [e, hs] at h2; exact lt_irrefl _ h2
    · exact (not_congr (v3N_nonneg_iff hpos hD hs (t := 680769) (by norm_num) (by norm_num))).2
        (not_le.2 e) h2.le

/-- **The exact range of the bound for `V³`**, for `q > 1/2`: the cell is at most `3/4` exactly for
`q ≤ b` and for `q ≥ 1`. In particular it holds for every `q ≥ 1`, and fails for `b < q < 1`. -/
theorem v3_le_iff {q b x : K} (hq : 1 < 2 * q) (hx : x * v3Den q = v3Num q) (hb : 0 < b) (hb1 : b ≤ 1)
    (h0 : v3N 1 b = 0) : 4 * x ≤ 3 ↔ q ≤ b ∨ 1 ≤ q := by
  have h2 : 0 < 2 * q - 1 := by linarith
  have q0 : 0 < q := by linarith
  have hd : 0 < v3Den q := by unfold v3Den; positivity
  rw [le_iff_of_den_pos hd hx, v3_factor]
  rcases le_or_gt 1 q with h | h
  · exact ⟨fun _ => Or.inr h, fun _ => mul_nonneg (sub_nonneg.2 h) (v3N_pos_of_one_le h).le⟩
  · have hn : q - 1 < 0 := by linarith
    constructor
    · intro hh
      left
      by_contra hbq
      have := v3N_lt hb (not_le.1 hbq) h.le
      rw [h0, mul_zero] at this
      have := pos_of_mul_pos_right this hb.le
      exact absurd (mul_neg_of_neg_of_pos hn this) (not_lt.2 hh)
    · rintro (hh | hh)
      · refine mul_nonneg_of_nonpos_of_nonpos hn.le ?_
        rcases hh.eq_or_lt with rfl | hh
        · exact h0.le
        · have := v3N_lt q0 hh hb1
          rw [h0, mul_zero] at this
          exact (neg_of_mul_neg_right this hb.le).le
      · exact absurd h (not_lt.2 hh)

/-- For `0 < q < 1/2` the cell of `V³` exceeds `3/4`. -/
theorem v3_gt_of_lt_half {q x : K} (q0 : 0 < q) (hq : 2 * q < 1) (hx : x * v3Den q = v3Num q) :
    3 < 4 * x := by
  have hN : v3N 1 q < 0 := by
    have : v3N 1 q = q * (4 * q ^ 11 + 8 * q ^ 10 + 29 * q ^ 6 + q ^ 3 + 19 * q ^ 2 + 4 * q)
        - (4 * q ^ 10 + 10 * q ^ 9 + q ^ 8 + 2 * q ^ 5 + 8 * q + 4) := by unfold v3N; ring
    have hk (k : ℕ) : q ^ (k + 1) * 2 ≤ q ^ k := by
      rw [pow_succ]; nlinarith [pow_pos q0 k]
    have b1 := hk 1; have b2 := hk 2; have b3 := hk 3; have b4 := hk 4; have b5 := hk 5
    have b6 := hk 6; have b7 := hk 7; have b8 := hk 8; have b9 := hk 9; have b10 := hk 10
    have b11 := hk 11
    have p10 := pow_pos q0 10; have p9 := pow_pos q0 9; have p8 := pow_pos q0 8; have p5 := pow_pos q0 5
    unfold v3N
    simp only [Nat.reduceAdd, pow_one] at *
    linarith
  have hd : 0 < q ^ 3 * (q ^ 2 + 1) ^ 3 := by positivity
  have e : (q ^ 3 * (q ^ 2 + 1) ^ 3 * (1 - 2 * q)) * (4 * x - 3) = (q - 1) * v3N 1 q := by
    rw [← v3_factor, ← hx]; unfold v3Den; ring
  have h3 : 0 < (q - 1) * v3N 1 q := mul_pos_of_neg_of_neg (by linarith) hN
  rw [← e] at h3
  have := pos_of_mul_pos_right h3 (mul_nonneg hd.le (by linarith))
  linarith

end QOU.Nuclear.WeakVertexCellRange
