import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# An up/down ordering flip between generations needs a rank-two flavour array

Draft (round 2 of the charm/strange attack, 2026-12-18). Single-file check only: `lean` v4.24.0 against the
clone's prebuilt Mathlib oleans, 0 errors, 0 warnings, axioms propext/Classical.choice/Quot.sound.
The full project was not built.
Mathlib only, no `sorry`, no empirical numbers.

Encode the 3×2 flavour mass array `M(k, w)` (generation `k`, weight `w ∈ {+, −}`) as two
functions `up down : ι → R`, with `up k = M(k,+)` and `down k = M(k,−)`. The `(j,k)` minor is
`up j * down k - up k * down j`.

**Human-readable statements.** Over an ordered commutative ring `R`
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):

1. `minor_eq_zero_of_rankOne`: a single rank-one piece `M(k,w) = a k * c w` has every minor zero.
2. `sub_mul_down_eq`: if the `(j,k)` minor vanishes, then
   `(up k - down k) * down j = (up j - down j) * down k`.
3. `lt_iff_lt_of_minor_eq_zero`: if the `(j,k)` minor vanishes and both down entries are
   positive, then `up j < down j ↔ up k < down k` (the same ordering in both generations).
4. `ordering_uniform_of_rankOne`: for a rank-one array with positive down column, the ordering
   of `M(k,+)` against `M(k,−)` is the same for every generation: no `u < d`, `c > s` flip.
5. `minor_neg_of_flip`: if `up j < down j` and `down k < up k` with positive down entries,
   then the `(j,k)` minor is strictly negative.
6. `not_rankOne_of_flip`: such a flip is impossible for a single rank-one piece `a ⊗ c`.
   So the observed pattern `m_u < m_d`, `m_c > m_s` needs at least two rank-one pieces
   (two Yukawa structures in the GUT reading).

Positivity is used only on the down column (`0 < down j`, `0 < down k`); item 1 needs no order.
-/

namespace QOU.StandardModel.OrderingFlipNeedsRankTwo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*}

/-- The `(j,k)` minor of the 3×2 flavour array (`up = M(·,+)`, `down = M(·,−)`). -/
def minor (up down : ι → R) (j k : ι) : R :=
  up j * down k - up k * down j

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Item 1: a single rank-one piece has vanishing minors (no order needed). -/
theorem minor_eq_zero_of_rankOne (a : ι → R) (cu cd : R) (j k : ι) :
    minor (fun i => a i * cu) (fun i => a i * cd) j k = 0 := by
  unfold minor
  ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Item 2: the key identity behind the sign transfer. -/
theorem sub_mul_down_eq (up down : ι → R) (j k : ι) (h0 : minor up down j k = 0) :
    (up k - down k) * down j = (up j - down j) * down k := by
  unfold minor at h0
  linear_combination (-1 : R) * h0

/-- Helper: `0 < a` and `0 < b * a` give `0 < b` (strictly ordered ring). -/
private lemma pos_of_mul_pos_of_pos {a b : R} (ha : 0 < a) (hab : 0 < b * a) : 0 < b := by
  by_contra hb
  have hb' : b ≤ 0 := le_of_not_gt hb
  have : b * a ≤ 0 * a := mul_le_mul_of_nonneg_right hb' (le_of_lt ha)
  rw [zero_mul] at this
  exact not_lt_of_ge this hab

/-- Helper: `0 < a` and `b * a < 0` give `b < 0`. -/
private lemma neg_of_mul_neg_of_pos {a b : R} (ha : 0 < a) (hab : b * a < 0) : b < 0 := by
  by_contra hb
  have hb' : 0 ≤ b := le_of_not_gt hb
  have : 0 * a ≤ b * a := mul_le_mul_of_nonneg_right hb' (le_of_lt ha)
  rw [zero_mul] at this
  exact not_lt_of_ge this hab

/-- Item 3: a vanishing minor transfers the up/down ordering from generation `j` to `k`. -/
theorem lt_iff_lt_of_minor_eq_zero (up down : ι → R) (j k : ι)
    (hj : 0 < down j) (hk : 0 < down k) (h0 : minor up down j k = 0) :
    up j < down j ↔ up k < down k := by
  have key := sub_mul_down_eq up down j k h0
  constructor
  · intro h
    have hneg : (up j - down j) * down k < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr h) hk
    rw [← key] at hneg
    exact sub_neg.mp (neg_of_mul_neg_of_pos hj hneg)
  · intro h
    have hneg : (up k - down k) * down j < 0 :=
      mul_neg_of_neg_of_pos (sub_neg.mpr h) hj
    rw [key] at hneg
    exact sub_neg.mp (neg_of_mul_neg_of_pos hk hneg)

/-- The reverse ordering (`down < up`, the `c > s` direction) also transfers. -/
theorem gt_iff_gt_of_minor_eq_zero (up down : ι → R) (j k : ι)
    (hj : 0 < down j) (hk : 0 < down k) (h0 : minor up down j k = 0) :
    down j < up j ↔ down k < up k := by
  have key := sub_mul_down_eq up down j k h0
  constructor
  · intro h
    have hpos : 0 < (up j - down j) * down k := mul_pos (sub_pos.mpr h) hk
    rw [← key] at hpos
    exact sub_pos.mp (pos_of_mul_pos_of_pos hj hpos)
  · intro h
    have hpos : 0 < (up k - down k) * down j := mul_pos (sub_pos.mpr h) hj
    rw [key] at hpos
    exact sub_pos.mp (pos_of_mul_pos_of_pos hk hpos)

/-- Item 4: a rank-one array with positive down column has the same up/down ordering in every
generation. -/
theorem ordering_uniform_of_rankOne (a : ι → R) (cu cd : R)
    (hpos : ∀ i, 0 < a i * cd) (j k : ι) :
    (a j * cu < a j * cd ↔ a k * cu < a k * cd) ∧
      (a j * cd < a j * cu ↔ a k * cd < a k * cu) := by
  have h0 := minor_eq_zero_of_rankOne a cu cd j k
  exact ⟨lt_iff_lt_of_minor_eq_zero (fun i => a i * cu) (fun i => a i * cd) j k
      (hpos j) (hpos k) h0,
    gt_iff_gt_of_minor_eq_zero (fun i => a i * cu) (fun i => a i * cd) j k
      (hpos j) (hpos k) h0⟩

/-- Item 5: an ordering flip (`up j < down j`, `down k < up k`) forces a strictly negative minor. -/
theorem minor_neg_of_flip (up down : ι → R) (j k : ι)
    (hj : 0 < down j) (hk : 0 < down k)
    (hflipj : up j < down j) (hflipk : down k < up k) :
    minor up down j k < 0 := by
  unfold minor
  have h1 : up j * down k < down j * down k := mul_lt_mul_of_pos_right hflipj hk
  have h2 : down j * down k < down j * up k := mul_lt_mul_of_pos_left hflipk hj
  have h3 : down j * up k = up k * down j := mul_comm _ _
  linarith

/-- Item 6: no single rank-one piece `a ⊗ (cu, cd)` produces an ordering flip. -/
theorem not_rankOne_of_flip (up down : ι → R) (j k : ι)
    (hj : 0 < down j) (hk : 0 < down k)
    (hflipj : up j < down j) (hflipk : down k < up k) :
    ¬ ∃ (a : ι → R) (cu cd : R), (∀ i, up i = a i * cu) ∧ (∀ i, down i = a i * cd) := by
  rintro ⟨a, cu, cd, hu, hd⟩
  have hneg := minor_neg_of_flip up down j k hj hk hflipj hflipk
  have hzero : minor up down j k = 0 := by
    unfold minor
    rw [hu j, hu k, hd j, hd k]
    ring
  rw [hzero] at hneg
  exact lt_irrefl 0 hneg

end QOU.StandardModel.OrderingFlipNeedsRankTwo
